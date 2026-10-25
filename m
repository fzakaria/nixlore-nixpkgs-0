From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid.mencia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] samtools: 1.22.1 -> 1.24
Date: Sun, 25 Oct 2026 21:18:54 +0000
Message-ID: <578983.patch.e5e76d1da166@nixpkgs.nixlore.dev>
In-Reply-To: <578983@nixpkgs.nixlore.dev>
References: <578983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578983/commits/e5e76d1da16667fcab0c1ca129147fb1dc31a2b5
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add nix-update-script passthru, a changelog, structuredAttrs and
strictDeps.

https://github.com/samtools/samtools/releases/tag/1.24

Co-authored-by: 2kybe3 <kybe@kybe.xyz>
Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
Assisted-by: opencode:qwen3.8-flash
---
 pkgs/by-name/sa/samtools/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/samtools/package.nix b/pkgs/by-name/sa/samtools/package.nix
index 8917ccf4b489..64111624de5e 100644
--- a/pkgs/by-name/sa/samtools/package.nix
+++ b/pkgs/by-name/sa/samtools/package.nix
@@ -5,16 +5,20 @@
   zlib,
   htslib,
   perl,
+  nix-update-script,
   ncurses ? null,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "samtools";
-  version = "1.22.1";
+  version = "1.24";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchurl {
     url = "https://github.com/samtools/samtools/releases/download/${finalAttrs.version}/samtools-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-Aqpc0LpS4GwggAVOBZ19d6iF3+lxfDHNid/npAR+2g4=";
+    hash = "sha256-ibKkQBI+6qQAOSzhc259YM6QQYQwJ9doGXU8WoJGv90=";
   };
 
   # tests require `bgzip` from the htslib package
@@ -47,10 +51,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Tools for manipulating SAM/BAM/CRAM format";
     license = lib.licenses.mit;
-    homepage = "http://www.htslib.org/";
+    homepage = "https://www.htslib.org/";
+    changelog = "https://github.com/samtools/samtools/releases/tag/${finalAttrs.version}";
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       mimame
