From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zipline: 4.3.0 -> 4.3.1
Date: Tue, 09 Sep 2025 17:06:32 +0000
Message-ID: <441515.patch.4cfb1f0de671@nixpkgs.nixlore.dev>
In-Reply-To: <441515@nixpkgs.nixlore.dev>
References: <441515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441515/commits/4cfb1f0de6712941d6cde2a8c9c3a454cdaaa19c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/diced/zipline/releases/tag/v4.3.1
Diff: https://github.com/diced/zipline/compare/v4.3.0...v4.3.1
(cherry picked from commit 86283ed33c9ef4723393569207f2d634b8b14215)
---
 pkgs/by-name/zi/zipline/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
index 8ae1bd49ffe2..371922fa4017 100644
--- a/pkgs/by-name/zi/zipline/package.nix
+++ b/pkgs/by-name/zi/zipline/package.nix
@@ -5,7 +5,6 @@
   pnpm_10,
   nodejs_24,
   makeWrapper,
-  prisma,
   prisma-engines,
   ffmpeg,
   openssl,
@@ -49,13 +48,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zipline";
-  version = "4.3.0";
+  version = "4.3.1";
 
   src = fetchFromGitHub {
     owner = "diced";
     repo = "zipline";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/UNSAvXfVeybFGFFQaVklAbKGT64pa37DmUilzo5ss4=";
+    hash = "sha256-tQRfgLU0Dvf3vhELsttprfzscvHUgI1u7k9RA4S4vqo=";
     leaveDotGit = true;
     postFetch = ''
       git -C $out rev-parse --short HEAD > $out/.git_head
@@ -63,15 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
-  postPatch = ''
-    substituteInPlace src/lib/db/migration/index.ts \
-      --replace-fail "pnpm prisma" ${lib.getExe' prisma "prisma"}
-  '';
-
   pnpmDeps = pnpm_10.fetchDeps {
     inherit (finalAttrs) pname version src;
     fetcherVersion = 2;
-    hash = "sha256-TCbtaxc8AEpFhaHpK+NIrLPR6dQ+iFIEfEfwKob61yI=";
+    hash = "sha256-zbr57RVBKGpnL5u0evbQAKGyMftHXj6cuntYBHiUxiM=";
   };
 
   buildInputs = [
