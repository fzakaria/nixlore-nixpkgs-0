From: "Nikita Rudenko" <rudenkornk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/wireless: add pkcs11 option for smartcard/TPM EAP-TLS
Date: Sat, 08 Aug 2026 23:57:14 +0000
Message-ID: <550650.patch.3c1563438b16@nixpkgs.nixlore.dev>
In-Reply-To: <550650@nixpkgs.nixlore.dev>
References: <550650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550650/commits/3c1563438b16d8e442b17f6790ba56b6e5be6ae4
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/wpa_supplicant.nix    | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index e64139047577..7cfbb543be40 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -115,6 +115,22 @@ let
       stopIfChanged = false;
       restartTriggers = [ config.environment.etc."wpa_supplicant/nixos.conf".source ];
 
+      # OpenSSL's dynamic engine loader only searches its own store path,
+      # which does not contain the pkcs11 engine (it is built separately,
+      # in libp11), so ENGINE_by_id("pkcs11") fails unless the search path
+      # is redirected to the libp11 package
+      environment = lib.optionalAttrs cfg.pkcs11.enable (
+        {
+          OPENSSL_ENGINES = "${cfg.pkcs11.package}/lib/engines";
+        }
+        # security.tpm2.tctiEnvironment exports its variables only to login
+        # shells, not to systemd units, so mirror the TCTI selection here for
+        # the TPM2 PKCS11 module
+        // lib.optionalAttrs config.security.tpm2.tctiEnvironment.enable {
+          inherit (config.environment.variables) TPM2_PKCS11_TCTI;
+        }
+      );
+
       path = [ pkgs.wpa_supplicant ];
       serviceConfig = {
         RuntimeDirectory = "wpa_supplicant";
@@ -617,6 +633,48 @@ in
         '';
       };
 
+      pkcs11 = {
+        enable = mkOption {
+          type = types.bool;
+          default = false;
+          description = ''
+            Whether to make the OpenSSL pkcs11 engine available to
+            wpa_supplicant, for EAP-TLS authentication with client keys on
+            PKCS#11 tokens such as smartcards or a TPM.
+
+            ::: {.note}
+            Hardware-backed tokens usually also require disabling
+            {option}`networking.wireless.enableHardening`, since the hardened
+            service cannot access device nodes such as the TPM.
+            :::
+
+            ::: {.note}
+            wpa_supplicant loads the engine through OpenSSL's dynamic engine
+            mechanism, which only searches OpenSSL's own store path;
+            This option points the search path (the `OPENSSL_ENGINES` environment
+            variable) at the configured libp11 package instead,
+            which shadows OpenSSL's built-in engine directory rather than extending it.
+
+            wpa_supplicant never requests the engines shipped there (afalg,
+            capi, loader_attic, padlock), so this is normally invisible.
+            A configuration that nevertheless loads one of them by name
+            inside this service (e.g. through a custom `OPENSSL_CONF`) can
+            restore the union of both directories:
+
+            ```nix
+            networking.wireless.pkcs11.package = pkgs.symlinkJoin {
+              name = "wpa-supplicant-engines";
+              paths = [ pkgs.libp11 ];
+              postBuild = "ln -s ''${pkgs.openssl.out}/lib/engines-3/*.so $out/lib/engines/";
+            };
+            ```
+            :::
+          '';
+        };
+
+        package = mkPackageOption pkgs "libp11" { };
+      };
+
       extraConfig = mkOption {
         type = types.lines;
         default = "";
