From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnuplot: Add info output
Date: Thu, 05 Feb 2026 16:51:25 +0000
Message-ID: <487343.patch.40514df8ffb1@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/40514df8ffb1a00d1ae4489ce859651e31b09b3a
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnuplot/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnuplot/package.nix b/pkgs/by-name/gn/gnuplot/package.nix
index 63b3699dd5c6..ca69f1373b2a 100644
--- a/pkgs/by-name/gn/gnuplot/package.nix
+++ b/pkgs/by-name/gn/gnuplot/package.nix
@@ -29,6 +29,7 @@
   coreutils,
   withQt ? false,
   qt5,
+  pkgsBuildBuild,
 }:
 
 let
@@ -44,10 +45,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-nTnYSZyVM1UBRAkjdarEW6i/DBjJzuUIl/5BG22TAE4=";
   };
 
+  outputs = [
+    "out"
+    "info"
+  ];
+
   nativeBuildInputs = [
     makeWrapper
     pkg-config
     texinfo
+    pkgsBuildBuild.emacs-nox # plain emacs-nox fails to build in cross setup
   ]
   ++ lib.optionals withQt [
     qt5.qttools
@@ -98,8 +105,8 @@ stdenv.mkDerivation (finalAttrs: {
   dontWrapGApps = true;
   dontWrapQtApps = true;
 
-  # binary wrappers don't support --run
   postInstall = lib.optionalString withX ''
+    # binary wrappers don't support --run
     wrapProgramShell $out/bin/gnuplot \
        --prefix PATH : '${
          lib.makeBinPath [
@@ -111,9 +118,11 @@ stdenv.mkDerivation (finalAttrs: {
        "''${gappsWrapperArgs[@]}" \
        "''${qtWrapperArgs[@]}" \
        --run '. ${./set-gdfontpath-from-fontconfig.sh}'
+
+    make -C docs install-info
   '';
 
-  # When cross-compiling, don't build docs and demos.
+  # When cross-compiling, don't build demos and docs (except info - see above).
   # Inspiration taken from https://sourceforge.net/p/gnuplot/gnuplot-main/merge-requests/10/
   makeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     "-C src"
@@ -126,7 +135,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Portable command-line driven graphing utility for many platforms";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     license = lib.licenses.gnuplot;
-    maintainers = with lib.maintainers; [ xiaoxiangmoe wentasah ];
+    maintainers = with lib.maintainers; [
+      xiaoxiangmoe
+      wentasah
+    ];
     mainProgram = "gnuplot";
   };
 })
