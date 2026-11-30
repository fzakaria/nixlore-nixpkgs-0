From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stb: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 15:56:18 +0000
Message-ID: <595633.patch.451b56615293@nixpkgs.nixlore.dev>
In-Reply-To: <595633@nixpkgs.nixlore.dev>
References: <595633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595633/commits/451b56615293d90c6afae34ad7bf5e510b2f91ff
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/st/stb/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stb/package.nix b/pkgs/by-name/st/stb/package.nix
index cd3e8b268a66..b3414820e513 100644
--- a/pkgs/by-name/st/stb/package.nix
+++ b/pkgs/by-name/st/stb/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  testers,
   copyPkgconfigItems,
   makePkgconfigItem,
   unstableGitUpdater,
@@ -35,6 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontBuild = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out/include/stb
@@ -43,7 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru = {
+    updateScript = unstableGitUpdater { };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
 
   meta = {
     description = "Single-file public domain libraries for C/C++";
@@ -55,5 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.all;
     maintainers = [ ];
+    pkgConfigModules = [ "stb" ];
   };
 })
