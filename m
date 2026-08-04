From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] nixos/programs/ioquake3: use lib.getExe instead of binary path
Date: Tue, 04 Aug 2026 06:59:44 +0000
Message-ID: <549043.patch.68fa1f51b8a9@nixpkgs.nixlore.dev>
In-Reply-To: <549043@nixpkgs.nixlore.dev>
References: <549043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549043/commits/68fa1f51b8a9639c20da9d9f951b8b55dac77d83
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ioquake3.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/ioquake3.nix b/nixos/modules/programs/ioquake3.nix
index d8419ff452f3..ab5dac9c8a96 100644
--- a/nixos/modules/programs/ioquake3.nix
+++ b/nixos/modules/programs/ioquake3.nix
@@ -23,12 +23,17 @@ let
   configFile = pkgs.writeText "ioquake3-settings.cfg" (toIoquake3Config cfg.settings);
 
   ioquake3Wrapped = pkgs.symlinkJoin {
-    name = "ioquake3-wrapped";
+    name = "${cfg.package.pname}-wrapped";
     paths = [ cfg.package ];
-    nativeBuildInputs = [ pkgs.makeWrapper ];
+    nativeBuildInputs = [ pkgs.makeBinaryWrapper ];
+
     postBuild = ''
-      wrapProgram "$out/bin/ioquake3" --add-flags "+set fs_basepath ${cfg.baseq3} +set fs_cdpath ${fsBasepath} +exec settings.cfg"
+      makeBinaryWrapper ${lib.getExe cfg.package} \
+        $out/bin/${baseNameOf (lib.getExe cfg.package)} \
+        --add-flags "+set fs_basepath ${cfg.baseq3} +set fs_cdpath ${fsBasepath} +exec settings.cfg"
     '';
+
+    meta.mainProgram = baseNameOf (lib.getExe cfg.package);
   };
 in
 {
@@ -63,6 +68,13 @@ in
       '';
     };
 
+    finalPackage = lib.mkOption {
+      type = lib.types.package;
+      readOnly = true;
+      internal = true;
+      description = "The wrapped ioquake3 package.";
+    };
+
     settings = lib.mkOption {
       type = lib.types.attrsOf (
         lib.types.oneOf [
@@ -93,8 +105,9 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    programs.ioquake3.finalPackage = ioquake3Wrapped;
     environment = {
-      systemPackages = [ ioquake3Wrapped ];
+      systemPackages = [ cfg.finalPackage ];
       etc."xdg/ioquake3/baseq3/settings.cfg".source = configFile;
     };
   };
