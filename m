From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/programs/ioquake3: add baseq3 option
Date: Wed, 05 Aug 2026 08:31:08 +0000
Message-ID: <549447.patch.1cb49a969020@nixpkgs.nixlore.dev>
In-Reply-To: <549447@nixpkgs.nixlore.dev>
References: <549447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549447/commits/1cb49a969020fb388d6297fbef3dbb78479010da
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ioquake3.nix | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/ioquake3.nix b/nixos/modules/programs/ioquake3.nix
index 1f35d8270c6f..d8419ff452f3 100644
--- a/nixos/modules/programs/ioquake3.nix
+++ b/nixos/modules/programs/ioquake3.nix
@@ -27,7 +27,7 @@ let
     paths = [ cfg.package ];
     nativeBuildInputs = [ pkgs.makeWrapper ];
     postBuild = ''
-      wrapProgram "$out/bin/ioquake3" --add-flags  "+set fs_basepath ${fsBasepath} +exec settings.cfg"
+      wrapProgram "$out/bin/ioquake3" --add-flags "+set fs_basepath ${cfg.baseq3} +set fs_cdpath ${fsBasepath} +exec settings.cfg"
     '';
   };
 in
@@ -37,6 +37,32 @@ in
 
     package = lib.mkPackageOption pkgs "ioquake3" { };
 
+    baseq3 = lib.mkOption {
+      type = with lib.types; (either package path);
+      default = pkgs.symlinkJoin {
+        name = "quake3-demo-content";
+        paths = [
+          pkgs.quake3demodata
+          pkgs.quake3pointrelease
+        ];
+      };
+      defaultText = "Freely redistributable Quake 3 demo data (`pak0`) plus the 1.32 point release files (`pak1`-`pak8`), merged together.";
+      example = "/var/lib/quake3";
+      description = ''
+        Path to the directory containing the baseq3 files (pak*.pk3).
+
+        Defaults to the freely redistributable demo data (pak0) merged
+        with the 1.32 point release files (pak1-pak8), so the game runs
+        out of the box without owning a retail copy.
+
+        This value is passed directly as fs_basepath, so pak files are
+        searched for in `''${baseq3}/baseq3/`, e.g. a value of
+        `/var/lib/quake3` expects `/var/lib/quake3/baseq3/pak0.pk3` and
+        so on. To use a full retail install instead, point this at the
+        directory containing its `baseq3` folder.
+      '';
+    };
+
     settings = lib.mkOption {
       type = lib.types.attrsOf (
         lib.types.oneOf [
