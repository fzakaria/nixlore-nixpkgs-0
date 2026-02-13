From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.mpv-cheatsheet: use 'webpack-cli'
Date: Fri, 13 Feb 2026 17:29:17 +0000
Message-ID: <490168.patch.09229b61694e@nixpkgs.nixlore.dev>
In-Reply-To: <490168@nixpkgs.nixlore.dev>
References: <490168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490168/commits/09229b61694e70306f5addce9f78193c7cb7b1fe
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`browserify` has been unmaintained for a couple of years, and is on the
cusp of being removed from Nixpkgs (as part of the effort to remove
`nodePackages`).
---
 pkgs/by-name/mp/mpv/scripts/mpv-cheatsheet.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-cheatsheet.nix b/pkgs/by-name/mp/mpv/scripts/mpv-cheatsheet.nix
index 6c148bb84f11..1b85d09b5916 100644
--- a/pkgs/by-name/mp/mpv/scripts/mpv-cheatsheet.nix
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-cheatsheet.nix
@@ -2,8 +2,8 @@
   lib,
   fetchFromGitHub,
   gitUpdater,
-  nodePackages,
   stdenvNoCC,
+  webpack-cli,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mpv-cheatsheet";
@@ -17,12 +17,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   };
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
-  nativeBuildInputs = [ nodePackages.browserify ];
+  nativeBuildInputs = [ webpack-cli ];
 
   buildPhase = ''
     runHook preBuild
 
-    make dist/${finalAttrs.passthru.scriptName}
+    # Generate readable output, similar to upstream's use of `browserify`
+    webpack --devtool source-map --mode development
 
     runHook postBuild
   '';
@@ -30,7 +31,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -D dist/${finalAttrs.passthru.scriptName} $out/share/mpv/scripts/${finalAttrs.passthru.scriptName}
+    install -D dist/main.js $out/share/mpv/scripts/${finalAttrs.passthru.scriptName}
 
     runHook postInstall
   '';
