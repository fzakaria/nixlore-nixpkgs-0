From: "Nikita Rudenko" <rudenkornk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/networkmanager: add E2E test for wpa_supplicant with TPM
Date: Sat, 08 Aug 2026 23:57:17 +0000
Message-ID: <550650.patch.a2ed9f773da2@nixpkgs.nixlore.dev>
In-Reply-To: <550650@nixpkgs.nixlore.dev>
References: <550650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550650/commits/a2ed9f773da2a973c2b36dec1c7ae2468ccab6b9
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/networking/networkmanager.nix | 258 ++++++++++++++++++++++
 nixos/tests/networking/router-eap.nix     |  43 +++-
 2 files changed, 299 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/networking/networkmanager.nix b/nixos/tests/networking/networkmanager.nix
index 27703a4d8afb..9177b9691ac8 100644
--- a/nixos/tests/networking/networkmanager.nix
+++ b/nixos/tests/networking/networkmanager.nix
@@ -32,6 +32,9 @@ let
     openssl x509 -req -in client1.csr -CA $out/ca.cert -CAkey $out/ca.key \
       -days 365000 -set_serial 101 -out $out/client1.cert
   '';
+  eapWifiSsid = "NixOS EAP";
+  vwifiPort = 8212;
+  vwifiServerAddress = "192.168.1.2";
 
   # this is intended as a client test since you shouldn't use NetworkManager for a router or server
   # so using systemd-networkd for the router vm is fine in these tests.
@@ -298,6 +301,261 @@ let
         router.wait_until_succeeds("journalctl -b --unit freeradius.service --grep='TLS-Client-Cert-Common-Name = \"client1.example.com\"'")
       '';
     };
+    eapPkcs11 = {
+      name = "eap / 802.1x over vwifi with a TPM-backed PKCS#11 private key";
+      nodes = {
+        airgap = {
+          networking = {
+            useDHCP = false;
+            interfaces.eth1.ipv4.addresses = lib.mkForce [
+              {
+                address = vwifiServerAddress;
+                prefixLength = 24;
+              }
+            ];
+          };
+          services.vwifi.server = {
+            enable = true;
+            ports.tcp = vwifiPort;
+            openFirewall = true;
+          };
+          virtualisation.vlans = [ 1 ];
+        };
+        router = {
+          imports = [
+            (import ./router-eap.nix {
+              inherit eapCerts;
+              wifi = {
+                interface = "wlan0";
+                ssid = eapWifiSsid;
+              };
+            })
+          ];
+          services.vwifi = {
+            module = {
+              enable = true;
+              macPrefix = "74:F8:F6:00:01";
+            };
+            client = {
+              enable = true;
+              serverAddress = vwifiServerAddress;
+              serverPort = vwifiPort;
+            };
+          };
+        };
+        client = clientConfig {
+          environment = {
+            etc = {
+              "wpa_supplicant/ca.cert" = {
+                source = "${eapCerts}/ca.cert";
+                user = "wpa_supplicant";
+                mode = "0400";
+              };
+              "wpa_supplicant/client1.cert" = {
+                source = "${eapCerts}/client1.cert";
+                user = "wpa_supplicant";
+                mode = "0400";
+              };
+            };
+            systemPackages = [
+              pkgs.opensc
+              pkgs.p11-kit
+            ];
+          };
+
+          networking = {
+            interfaces = lib.mkForce {
+              eth1.ipv4.addresses = [
+                {
+                  address = "192.168.1.3";
+                  prefixLength = 24;
+                }
+              ];
+            };
+            networkmanager = {
+              unmanaged = [ "eth1" ];
+              ensureProfiles.profiles.default = {
+                connection = {
+                  type = "wifi";
+                  interface-name = "wlan0";
+                };
+                wifi = {
+                  ssid = eapWifiSsid;
+                  mode = "infrastructure";
+                };
+                wifi-security.key-mgmt = "wpa-eap";
+                ipv4.method = "disabled";
+                ipv6.method = "disabled";
+                "802-1x" = {
+                  eap = "tls";
+                  identity = "client1.example.com";
+                  ca-cert = "/etc/wpa_supplicant/ca.cert";
+                  client-cert = "/etc/wpa_supplicant/client1.cert";
+                  private-key = "pkcs11:token=eap;object=client1;type=private";
+                  private-key-password = "userpin";
+                };
+              };
+            };
+            wireless = {
+              enable = lib.mkOverride 9 true;
+              driver = "nl80211";
+              pkcs11 = {
+                enable = true;
+                package = pkgs.libp11.overrideAttrs {
+                  # TODO: Remove this override once a libp11 release includes the fix for
+                  # https://github.com/OpenSC/libp11/issues/672
+                  version = "0.4.21-unstable-2026-08-19";
+                  src = pkgs.fetchFromGitHub {
+                    owner = "OpenSC";
+                    repo = "libp11";
+                    rev = "e72a2014eb078c7b784e2a9be3e7abd3dce8fd5a";
+                    hash = "sha256-V9ZRPUJp2FkK+Zb/qYC13SDE7+oyJ/hlnO/XEN2zDD8=";
+                  };
+                };
+              };
+            };
+          };
+
+          security.tpm2 = {
+            enable = true;
+            pkcs11.enable = true;
+            tctiEnvironment = {
+              enable = true;
+              deviceConf = "/dev/tpmrm-test";
+            };
+          };
+
+          services.udev.extraRules = ''
+            KERNEL=="tpmrm0", SYMLINK+="tpmrm-test"
+          '';
+
+          services.vwifi = {
+            module = {
+              enable = true;
+              macPrefix = "74:F8:F6:00:02";
+            };
+            client = {
+              enable = true;
+              serverAddress = vwifiServerAddress;
+              serverPort = vwifiPort;
+            };
+          };
+
+          systemd.services.tpm2-pkcs11-provision = {
+            description = "Provision the TPM2 PKCS#11 token for EAP-TLS";
+            requiredBy = [
+              "NetworkManager.service"
+              "wpa_supplicant.service"
+            ];
+            before = [
+              "NetworkManager.service"
+              "wpa_supplicant.service"
+            ];
+            requires = [ "dev-tpmrm0.device" ];
+            after = [
+              "dev-tpmrm0.device"
+              "systemd-tmpfiles-setup.service"
+            ];
+            path = [
+              pkgs.tpm2-pkcs11
+              pkgs.tpm2-tools
+            ];
+            environment = {
+              TPM2TOOLS_TCTI = "device:/dev/tpmrm-test";
+              TPM2_PKCS11_STORE = "/etc/tpm2_pkcs11";
+            };
+            serviceConfig = {
+              Type = "oneshot";
+              RemainAfterExit = true;
+              User = "wpa_supplicant";
+              Group = "wpa_supplicant";
+              SupplementaryGroups = [ "tss" ];
+            };
+            script = ''
+              test -c /dev/tpmrm-test
+              tpm2_ptool init \
+                --transient-parent=tpm2-tools-ecc-default \
+                --path="$TPM2_PKCS11_STORE"
+              tpm2_ptool addtoken \
+                --pid=1 \
+                --sopin=sopin \
+                --userpin=userpin \
+                --label=eap \
+                --path="$TPM2_PKCS11_STORE"
+              tpm2_ptool import \
+                --privkey=${eapCerts}/client1.key \
+                --algorithm=rsa \
+                --label=eap \
+                --key-label=client1 \
+                --userpin=userpin \
+                --path="$TPM2_PKCS11_STORE"
+            '';
+          };
+
+          virtualisation = {
+            tpm.enable = true;
+            vlans = [ 1 ];
+          };
+        };
+      };
+
+      testScript = ''
+        from datetime import timedelta
+
+        airgap.start()
+        airgap.wait_for_unit("vwifi-server.service")
+        airgap.wait_for_open_port(${toString vwifiPort})
+
+        router.start()
+        router.wait_for_unit("vwifi-client.service")
+        router.wait_for_unit("freeradius.service")
+        router.wait_for_unit("hostapd.service")
+
+        client.start()
+        client.wait_for_unit("vwifi-client.service")
+        client.wait_for_unit("tpm2-pkcs11-provision.service")
+        client.wait_for_unit("NetworkManager.service")
+        client.wait_for_unit("wpa_supplicant.service")
+
+        with subtest("The hardened supplicant can access the configured TPM device"):
+            client.succeed("systemctl cat wpa_supplicant.service | grep -F -- '-/dev/tpmrm-test'")
+            client.succeed("systemctl cat wpa_supplicant.service | grep -F 'DeviceAllow=/dev/tpmrm-test rw'")
+            client.succeed("systemctl show wpa_supplicant.service --property=SupplementaryGroups --value | grep -qw tss")
+
+        with subtest("The supplicant receives the PKCS#11 environment"):
+            client.succeed("systemctl show wpa_supplicant.service --property=Environment --value | grep -F 'OPENSSL_ENGINES='")
+            client.succeed("systemctl show wpa_supplicant.service --property=Environment --value | grep -F 'TPM2_PKCS11_TCTI=device:/dev/tpmrm-test'")
+
+        with subtest("The TPM-backed private key is available through p11-kit"):
+            client.succeed(
+                "TPM2_PKCS11_STORE=/etc/tpm2_pkcs11 "
+                "TPM2_PKCS11_TCTI=device:/dev/tpmrm-test "
+                "pkcs11-tool --module ${lib.getLib pkgs.p11-kit}/lib/p11-kit-proxy.so "
+                "--token-label=eap --login --pin=userpin --list-objects --type=privkey "
+                "| grep -F client1"
+            )
+
+        with subtest("The station connects to the hostapd access point over vwifi"):
+            client.wait_until_succeeds(
+                "journalctl -b --unit wpa_supplicant.service --grep='wlan0: CTRL-EVENT-CONNECTED'",
+                timeout=timedelta(seconds=120),
+            )
+            client.succeed(
+                "nmcli --terse --fields NAME,DEVICE connection show --active "
+                "| grep -Fx 'default:wlan0'"
+            )
+
+        with subtest("EAP-TLS authenticates with the TPM-backed private key"):
+            router.wait_until_succeeds(
+                "journalctl -b --unit freeradius.service --grep='Sent Access-Accept'",
+                timeout=timedelta(seconds=120),
+            )
+            router.wait_until_succeeds(
+                "journalctl -b --unit freeradius.service --grep='TLS-Client-Cert-Common-Name = \"client1.example.com\"'",
+                timeout=timedelta(seconds=120),
+            )
+      '';
+    };
   };
 in
 lib.mapAttrs (lib.const (
diff --git a/nixos/tests/networking/router-eap.nix b/nixos/tests/networking/router-eap.nix
index cd765af6d777..3fe2cf2eaaec 100644
--- a/nixos/tests/networking/router-eap.nix
+++ b/nixos/tests/networking/router-eap.nix
@@ -1,4 +1,7 @@
-{ eapCerts }:
+{
+  eapCerts,
+  wifi ? null,
+}:
 { config, pkgs, ... }:
 let
   radiusDir =
@@ -143,5 +146,41 @@ in
     debug = true;
   };
 
-  systemd.services.hostapd = wiredHostapdService;
+  services.hostapd = lib.mkIf (wifi != null) {
+    enable = true;
+    radios.${wifi.interface} = {
+      channel = 1;
+      networks.${wifi.interface} = {
+        inherit (wifi) ssid;
+        authentication.mode = "none";
+        settings = {
+          ieee8021x = true;
+          wpa = 2;
+          wpa_key_mgmt = "WPA-EAP";
+          rsn_pairwise = "CCMP";
+          eap_reauth_period = 3600;
+          own_ip_addr = "127.0.0.1";
+          nas_identifier = "ap.example.com";
+          auth_server_addr = "127.0.0.1";
+          auth_server_port = 1812;
+          auth_server_shared_secret = "insecure";
+        };
+      };
+    };
+  };
+
+  systemd.services.hostapd =
+    if wifi == null then
+      wiredHostapdService
+    else
+      {
+        after = [
+          "freeradius.service"
+          "vwifi-client.service"
+        ];
+        wants = [
+          "freeradius.service"
+          "vwifi-client.service"
+        ];
+      };
 }
