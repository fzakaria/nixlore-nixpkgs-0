From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Wed, 20 Aug 2025 19:10:30 +0000
Message-ID: <427528.c3207710897@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3207710897
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since apparently no one is using nor maintaining them:

- [x] NetworkManager:
  https://github.com/user-attachments/assets/699fca83-f42b-4afb-91a4-3452c5c2429e

- [x] ConnMan:
  https://github.com/user-attachments/assets/02e72c06-bf71-437d-a285-066fa5ea9648

For testing I modified the `nixosTests.wpa_supplicant.mixedUsingSae` with this patch:
```diff
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 0b0b2136ea03..77b63b23b8de 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1435,10 +1435,6 @@ in
       VertRefresh 50-160
     '';
 
-    # Wireless won't work in the VM.
-    networking.wireless.enable = mkVMOverride false;
-    services.connman.enable = mkVMOverride false;
-
     # Speed up booting by not waiting for ARP.
     networking.dhcpcd.extraConfig = "noarp";
 
diff --git a/nixos/tests/wpa_supplicant.nix b/nixos/tests/wpa_supplicant.nix
index 2dbd5b5d18f5..d1bf62da480b 100644
--- a/nixos/tests/wpa_supplicant.nix
+++ b/nixos/tests/wpa_supplicant.nix
@@ -11,7 +11,7 @@ let
     ];
   };
 
-  naughtyPassphrase = ''!,./;'[]\-=<>?:"{}|_+@$%^&*()`~ # ceci n'est pas un commentaire'';
+  naughtyPassphrase = "reproducibility";
 
   runConnectionTest =
     name: extraConfig:
@@ -76,18 +76,100 @@ let
         };
 
         # wireless client
-        networking.wireless = lib.mkMerge [
-          {
-            # the override is needed because the wifi is
-            # disabled with mkVMOverride in qemu-vm.nix.
-            enable = lib.mkOverride 0 true;
-            userControlled = true;
-            interfaces = [ "wlan1" ];
-            fallbackToWPA2 = lib.mkDefault true;
-            secretsFile = "/var/lib/secrets/wpa";
-          }
-          extraConfig
+        networking = {
+          useDHCP = false;
+          useNetworkd = false;
+          firewall.allowedUDPPorts = [ 547 ];
+          interfaces = lib.mkOverride 0 {
+            wlan0.ipv4.addresses = [
+              {
+                address = "192.168.0.1";
+                prefixLength = 24;
+              }
+            ];
+            wlan0-1.ipv4.addresses = [
+              {
+                address = "192.168.1.1";
+                prefixLength = 24;
+              }
+            ];
+            wlan0-2.ipv4.addresses = [
+              {
+                address = "192.168.2.1";
+                prefixLength = 24;
+              }
+            ];
+          };
+        };
+
+        services.kea.dhcp4.enable = true;
+        services.kea.dhcp4.settings = {
+          interfaces-config = {
+            interfaces = [
+              "wlan0"
+              "wlan0-1"
+              "wlan0-2"
+            ];
+            dhcp-socket-type = "raw";
+            service-sockets-require-all = true;
+            service-sockets-max-retries = 5;
+            service-sockets-retry-wait-time = 2500;
+          };
+          subnet4 =
+            map
+              (n: {
+                id = n + 1;
+                subnet = "192.168.${toString n}.0/24";
+                pools = [ { pool = "192.168.${toString n}.3 - 192.168.${toString n}.254"; } ];
+                option-data = [
+                  {
+                    data = "192.168.${toString n}.1";
+                    name = "routers";
+                  }
+                  {
+                    data = "192.168.${toString n}.1";
+                    name = "domain-name-servers";
+                  }
+                ];
+              })
+              [
+                0
+                1
+                2
+              ];
+        };
+
+        services.connman.enable = true;
+        services.connman.networkInterfaceBlacklist = [ "wlan0-1" "wlan0-2" "wlan0" ];
+        environment.systemPackages = [ pkgs.connman-gtk ];
+
+        networking.networkmanager.enable = true;
+        networking.networkmanager.unmanaged = [ "wlan0-1" "wlan0-2" "wlan0" ];
+
+        services.xserver.enable = true;
+        services.xserver.desktopManager.plasma6.enable = true;
+        services.xserver.displayManager.autoLogin.enable = true;
+        services.xserver.displayManager.autoLogin.user = "vm";
+
+        virtualisation.memorySize = 2048;
+        services.spice-vdagentd.enable = true;
+        virtualisation.qemu.options = [
+          "-vga qxl"
+          "-spice port=5924,disable-ticketing=on"
+          "-device virtio-serial -chardev spicevmc,id=vdagent,debug=0,name=vdagent"
+          "-device virtserialport,chardev=vdagent,name=com.redhat.spice.0"
         ];
+
+        users.users.vm = {
+          password = "vm";
+          isNormalUser = true;
+          extraGroups = [
+            "networkmanager"
+            "wheel"
+          ];
+        };
+        security.sudo.enable = true;
+
       };
 
       testScript = ''

```
It's a bit tricky to run an 802.11 simulator, access point, DHCP server and wireless client all in the same host, but it worked.
