From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] synfigstudio: modernize
Date: Fri, 07 Aug 2026 12:45:47 +0000
Message-ID: <550168.patch.918890bb6d33@nixpkgs.nixlore.dev>
In-Reply-To: <550168@nixpkgs.nixlore.dev>
References: <550168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550168/commits/918890bb6d33315fb70cb8d5f6e5d12a5fe7646e
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/synfigstudio/package.nix | 26 ++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sy/synfigstudio/package.nix b/pkgs/by-name/sy/synfigstudio/package.nix
index e1965c97b107..14b0d30d1d3f 100644
--- a/pkgs/by-name/sy/synfigstudio/package.nix
+++ b/pkgs/by-name/sy/synfigstudio/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   autoreconfHook,
   wrapGAppsHook3,
+  gitUpdater,
 
   cairo,
   ffmpeg,
@@ -37,24 +38,30 @@ let
     hash = "sha256-5jVd+YqHVHKkePXBb3zjXEVlgdlU6Yb6LC4CurvsBtE=";
   };
 
-  ETL = stdenv.mkDerivation {
+  ETL = stdenv.mkDerivation (finalAttrs: {
     pname = "ETL";
     inherit version src;
 
     sourceRoot = "${src.name}/ETL";
 
+    __structuredAttrs = true;
+    strictDeps = true;
+
     nativeBuildInputs = [
       pkg-config
       autoreconfHook
     ];
-  };
+  });
 
-  synfig = stdenv.mkDerivation {
+  synfig = stdenv.mkDerivation (finalAttrs: {
     pname = "synfig";
     inherit version src;
 
     sourceRoot = "${src.name}/synfig-core";
 
+    __structuredAttrs = true;
+    strictDeps = true;
+
     configureFlags = lib.optionals stdenv.cc.isClang [
       # Newer versions of clang default to C++17, but synfig and some of its dependencies use deprecated APIs that
       # are removed in C++17. Setting the language version to C++14 allows it to build.
@@ -86,14 +93,17 @@ let
       ffmpeg
       libmng
     ];
-  };
+  });
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "synfigstudio";
   inherit version src;
 
   sourceRoot = "${src.name}/synfig-studio";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   postPatch = ''
     patchShebangs images/splash_screen_development.sh
   '';
@@ -140,13 +150,17 @@ stdenv.mkDerivation {
   passthru = {
     # Expose libraries and cli tools
     inherit ETL synfig;
+
+    updateScript = gitUpdater { rev-prefix = "v"; };
   };
 
   meta = {
     description = "2D animation program";
     homepage = "https://www.synfig.org";
+    changelog = "https://github.com/synfig/synfig/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
+    mainProgram = "synfigstudio";
     maintainers = [ ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
