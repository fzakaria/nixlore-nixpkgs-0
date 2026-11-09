From: "Jade Wilk" <j.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wireless: add extraArgs for wpa_supplicant
Date: Mon, 09 Nov 2026 11:02:17 +0000
Message-ID: <585389.patch.291501745766@nixpkgs.nixlore.dev>
In-Reply-To: <585389@nixpkgs.nixlore.dev>
References: <585389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585389/commits/29150174576602b102b3a99559e5e6e23bc8e92d
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/wpa_supplicant.nix      | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index 9f6e0af18515..b7d540427fca 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -11,6 +11,7 @@ with lib;
 
 let
   cfg = config.networking.wireless;
+  wpaSupplicantCfg = config.networking.wireless.wpaSupplicant;
   opt = options.networking.wireless;
 
   wpa3Protocols = [
@@ -262,6 +263,8 @@ let
             "args=$iface_args"
         }
 
+        args+=" ${lib.escapeShellArgs wpaSupplicantCfg.extraArgs}"
+
         # finally start daemon
         # shellcheck disable=SC2086
         exec wpa_supplicant $args
@@ -277,6 +280,20 @@ in
     networking.wireless = {
       enable = mkEnableOption "wpa_supplicant";
 
+      wpaSupplicant = {
+        extraArgs = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
+          default = [ ];
+          example = [
+            "-dd"
+          ];
+          description = ''
+            Additional non-interface command line options to pass to `wpa_supplicant`.
+            Refer to `wpa_supplicant(8)` for the full list of command line options.
+          '';
+        };
+      };
+
       interfaces = mkOption {
         type = types.listOf types.str;
         default = [ ];
