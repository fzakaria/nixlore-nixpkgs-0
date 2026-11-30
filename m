From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dawarich: enable strictDeps, structuredAttrs
Date: Mon, 30 Nov 2026 14:54:41 +0000
Message-ID: <595606.patch.bc9ef4024982@nixpkgs.nixlore.dev>
In-Reply-To: <595606@nixpkgs.nixlore.dev>
References: <595606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595606/commits/bc9ef4024982d70320e2869837e871e932973e17
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dawarich/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
index 74d341e3b51b..cb83cc76c4d4 100644
--- a/pkgs/by-name/da/dawarich/package.nix
+++ b/pkgs/by-name/da/dawarich/package.nix
@@ -7,6 +7,7 @@
   defaultGemConfig,
   fetchFromGitHub,
   fetchNpmDeps,
+  bashNonInteractive,
   nixosTests,
   nodejs,
   npmHooks,
@@ -116,9 +117,12 @@ stdenv.mkDerivation (finalAttrs: {
     finalAttrs.dawarichGems.wrappedRuby
   ];
   buildInputs = [
+    bashNonInteractive
     finalAttrs.dawarichGems
   ];
 
+  strictDeps = true;
+
   buildPhase = ''
     runHook preBuild
 
@@ -166,6 +170,8 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = ./update.sh;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://github.com/Freika/dawarich/blob/${finalAttrs.version}/CHANGELOG.md";
     description = "Self-hostable alternative to Google Location History (Google Maps Timeline)";
