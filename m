From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zipline: 4.2.3 -> 4.3.0
Date: Sun, 07 Sep 2025 14:34:42 +0000
Message-ID: <440956.patch.bf449eb949b0@nixpkgs.nixlore.dev>
In-Reply-To: <440956@nixpkgs.nixlore.dev>
References: <440956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440956/commits/bf449eb949b017b7702060dfd8f6c6a6ce4957e8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/diced/zipline/releases/tag/v4.3.0
Diff: https://github.com/diced/zipline/compare/v4.2.3...v4.3.0
(cherry picked from commit ccb4d54897ab5d4940801e35c57b558b8696705d)
---
 pkgs/by-name/zi/zipline/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
index c215bfe4dbab..8ae1bd49ffe2 100644
--- a/pkgs/by-name/zi/zipline/package.nix
+++ b/pkgs/by-name/zi/zipline/package.nix
@@ -5,6 +5,7 @@
   pnpm_10,
   nodejs_24,
   makeWrapper,
+  prisma,
   prisma-engines,
   ffmpeg,
   openssl,
@@ -48,13 +49,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zipline";
-  version = "4.2.3";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "diced";
     repo = "zipline";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WyL/ItY/hvmBDRBB063QAIATPT51bPChkFKH7i32sz0=";
+    hash = "sha256-/UNSAvXfVeybFGFFQaVklAbKGT64pa37DmUilzo5ss4=";
     leaveDotGit = true;
     postFetch = ''
       git -C $out rev-parse --short HEAD > $out/.git_head
@@ -62,10 +63,15 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  postPatch = ''
+    substituteInPlace src/lib/db/migration/index.ts \
+      --replace-fail "pnpm prisma" ${lib.getExe' prisma "prisma"}
+  '';
+
   pnpmDeps = pnpm_10.fetchDeps {
     inherit (finalAttrs) pname version src;
-    fetcherVersion = 1;
-    hash = "sha256-LDLcde+p0wjy1BddiNxJwFLS/7O9jGpMNapojZIipeA=";
+    fetcherVersion = 2;
+    hash = "sha256-TCbtaxc8AEpFhaHpK+NIrLPR6dQ+iFIEfEfwKob61yI=";
   };
 
   buildInputs = [
@@ -106,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/{bin,share/zipline}
 
-    cp -r build generated node_modules prisma .next mimes.json code.json package.json $out/share/zipline
+    cp -r build node_modules prisma mimes.json code.json package.json $out/share/zipline
 
     mkBin() {
       makeWrapper ${lib.getExe nodejs_24} "$out/bin/$1" \
