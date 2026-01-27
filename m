From: "Turtlepaw" <turtlepaw422@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] continuwuity: add conduwuit command
Date: Tue, 27 Jan 2026 03:29:44 +0000
Message-ID: <484273.patch.9c2521f772b7@nixpkgs.nixlore.dev>
In-Reply-To: <484273@nixpkgs.nixlore.dev>
References: <484273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484273/commits/9c2521f772b7275d70a0892df2709212a2ff9c34
X-GitHub-Login: Turtlepaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/continuwuity.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/modules/services/matrix/continuwuity.nix b/nixos/modules/services/matrix/continuwuity.nix
index 7651080c91d1..dfa782fa01eb 100644
--- a/nixos/modules/services/matrix/continuwuity.nix
+++ b/nixos/modules/services/matrix/continuwuity.nix
@@ -11,6 +11,10 @@ let
 
   format = pkgs.formats.toml { };
   configFile = format.generate "continuwuity.toml" cfg.settings;
+
+  conduwuitWrapper = pkgs.writeShellScriptBin "conduwuit" ''
+    exec ${lib.getExe cfg.package} --config ${configFile} "$@"
+  '';
 in
 {
   meta.maintainers = with lib.maintainers; [
@@ -169,9 +173,22 @@ in
         for details on supported values.
       '';
     };
+
+    admin = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = cfg.enable;
+        defaultText = lib.literalExpression "config.services.matrix-continuwuity.enable";
+        description = "Add conduwuit command to PATH for administration";
+      };
+    };
   };
 
   config = lib.mkIf cfg.enable {
+    environment = lib.mkIf cfg.admin.enable {
+      systemPackages = [ conduwuitWrapper ];
+    };
+
     assertions = [
       {
         assertion = !(cfg.settings ? global.unix_socket_path) || !(cfg.settings ? global.address);
