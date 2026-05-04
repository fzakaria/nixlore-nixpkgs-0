From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taler-wallet-core: 1.3.1 -> 1.5.10
Date: Mon, 04 May 2026 16:01:01 +0000
Message-ID: <516556.patch.528c27ab5b0a@nixpkgs.nixlore.dev>
In-Reply-To: <516556@nixpkgs.nixlore.dev>
References: <516556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516556/commits/528c27ab5b0a7897d50120a71903282f1afaf1b5
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://git-www.taler.net/taler-typescript-core.git/diff/?h=v1.5.10&id=3816d089724c513299b62b20bdb88d94d5be67f5&id2=e02109a31627919a7e01c8e0965099f6467c6174
(cherry picked from commit ccfb472b0dd080197f73fb1a27972cc83adeb822)
---
 pkgs/by-name/ta/taler-wallet-core/package.nix | 40 +++++++++++--------
 1 file changed, 23 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ta/taler-wallet-core/package.nix b/pkgs/by-name/ta/taler-wallet-core/package.nix
index 68bcedf8f3c6..aa9500160aef 100644
--- a/pkgs/by-name/ta/taler-wallet-core/package.nix
+++ b/pkgs/by-name/ta/taler-wallet-core/package.nix
@@ -7,7 +7,7 @@
   fetchgit,
   srcOnly,
   removeReferencesTo,
-  nodejs_20,
+  nodejs_24,
   pnpm_9,
   fetchPnpmDeps,
   pnpmConfigHook,
@@ -17,8 +17,8 @@
   zip,
 }:
 let
-  nodeSources = srcOnly nodejs_20;
-  pnpm' = pnpm_9.override { nodejs = nodejs_20; };
+  nodeSources = srcOnly nodejs_24;
+  pnpm' = pnpm_9.override { nodejs = nodejs_24; };
   esbuild' = esbuild.override {
     buildGoModule =
       args:
@@ -40,17 +40,28 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "taler-wallet-core";
-  version = "1.0.12";
+  version = "1.5.10";
 
+  # NOTE: we have to use the tag's commit, else:
+  # > fatal: Not a valid object name
+  # > Unrecognized git object type:
+  # > Unable to checkout refs/tags/v1.5.10 from https://git-www.taler.net/taler-typescript-core.git.
   src = fetchgit {
-    url = "https://git.taler.net/taler-typescript-core.git";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-lTFiaIgkPw0FhrpYPwg5/MMl8Yo1MfkDPYEDSJ11rQ8=";
+    url = "https://git-www.taler.net/taler-typescript-core.git";
+    rev = "3816d089724c513299b62b20bdb88d94d5be67f5";
+    hash = "sha256-/KxB4uBbJbnFUPAc6a++bfTwl2CM1ZYjxPTDYwRh21Q=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm';
+    fetcherVersion = 3;
+    hash = "sha256-W5C2JVFbEccf4b+ppeEJ68au/2Tqfsry7ri6Qi1M50k=";
   };
 
   nativeBuildInputs = [
     customPython
-    nodejs_20
+    nodejs_24
     pnpmConfigHook
     pnpm'
     gitMinimal
@@ -58,14 +69,9 @@ stdenv.mkDerivation (finalAttrs: {
     zip
   ];
 
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
-    pnpm = pnpm';
-    fetcherVersion = 1;
-    hash = "sha256-pLe5smsXdzSBgz/OYNO5FVEI2L6y/p+jMxEkzqUaX34=";
-  };
-
-  buildInputs = [ nodejs_20 ];
+  buildInputs = [
+    nodejs_24
+  ];
 
   # Make a fake git repo with a commit.
   # Without this, the package does not build.
@@ -109,7 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
   env.ESBUILD_BINARY_PATH = lib.getExe esbuild';
 
   meta = {
-    homepage = "https://git.taler.net/wallet-core.git/";
+    homepage = "https://git-www.taler.net/taler-typescript-core.git";
     description = "CLI wallet for GNU Taler written in TypeScript and Anastasis Web UI";
     license = lib.licenses.gpl3Plus;
     teams = [ lib.teams.ngi ];
