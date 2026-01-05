From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/keyd: add package option
Date: Mon, 05 Jan 2026 16:26:26 +0000
Message-ID: <477200.patch.ee6170df5cf7@nixpkgs.nixlore.dev>
In-Reply-To: <477200@nixpkgs.nixlore.dev>
References: <477200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477200/commits/ee6170df5cf70895cc716e7ff7bbab3dd1bce2dc
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/keyd.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
index b80395460c8d..db48e19dde4f 100644
--- a/nixos/modules/services/hardware/keyd.nix
+++ b/nixos/modules/services/hardware/keyd.nix
@@ -75,6 +75,8 @@ in
   options.services.keyd = {
     enable = lib.mkEnableOption "keyd, a key remapping daemon";
 
+    package = lib.mkPackageOption pkgs "keyd" { };
+
     keyboards = lib.mkOption {
       type = lib.types.attrsOf (lib.types.submodule keyboardOptions);
       default = { };
@@ -138,7 +140,7 @@ in
       environment.KEYD_SOCKET = "/run/keyd/keyd.sock";
 
       serviceConfig = {
-        ExecStart = "${pkgs.keyd}/bin/keyd";
+        ExecStart = lib.getExe' cfg.package "keyd";
         Restart = "always";
 
         # TODO investigate why it doesn't work propeprly with DynamicUser
