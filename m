From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/river-classic: opt to specify config
Date: Fri, 02 Jan 2026 16:12:26 +0000
Message-ID: <476268.patch.6288a1f8377d@nixpkgs.nixlore.dev>
In-Reply-To: <476268@nixpkgs.nixlore.dev>
References: <476268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476268/commits/6288a1f8377df00b8990b88be18ca4fce25cf8e0
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/river.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/programs/wayland/river.nix b/nixos/modules/programs/wayland/river.nix
index 447d6d63368d..bb4255a6ffb8 100644
--- a/nixos/modules/programs/wayland/river.nix
+++ b/nixos/modules/programs/wayland/river.nix
@@ -14,6 +14,16 @@ in
   options.programs.river-classic = {
     enable = lib.mkEnableOption "river-classic, a dynamic tiling Wayland compositor";
 
+    initFile = lib.mkOption {
+      type = lib.types.path;
+      default = "${pkgs.river-classic}/example/init";
+      defaultText = lib.literalExpression "\${pkgs.river-classic}/example/init";
+      description = ''
+        Path to the river-classic init executable or script.
+        By default, it uses the example init script provided by the package.
+      '';
+    };
+
     package =
       lib.mkPackageOption pkgs "river-classic" {
         nullable = true;
