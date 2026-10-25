From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid.mencia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] bcftools: 1.22 -> 1.24
Date: Sun, 25 Oct 2026 21:18:55 +0000
Message-ID: <578983.patch.9b849534d4ff@nixpkgs.nixlore.dev>
In-Reply-To: <578983@nixpkgs.nixlore.dev>
References: <578983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578983/commits/9b849534d4ffd39b518ff640135da6be7165e389
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add nix-update-script passthru and a changelog, switch homepage to
https and drop the /bin/bash substitution in preCheck.

https://github.com/samtools/bcftools/releases/tag/1.24

Co-authored-by: 2kybe3 <kybe@kybe.xyz>
Assisted-by: opencode:qwen3.8-flash
---
 pkgs/by-name/bc/bcftools/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bc/bcftools/package.nix b/pkgs/by-name/bc/bcftools/package.nix
index 86124012879c..c6385aea7150 100644
--- a/pkgs/by-name/bc/bcftools/package.nix
+++ b/pkgs/by-name/bc/bcftools/package.nix
@@ -10,18 +10,18 @@
   curl,
   perl,
   python3,
-  bash,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bcftools";
-  version = "1.22";
+  version = "1.24";
 
   src = fetchFromGitHub {
     owner = "samtools";
     repo = "bcftools";
     tag = finalAttrs.version;
-    hash = "sha256-S+FuqjiOf38sAQKWYOixv/MlXGnuDmkx9z4Co/pk/eM=";
+    hash = "sha256-ZwlrnfCUwrBpS1CfwPtw1To94ygbK4qoGeiuhkDPm2Q=";
   };
 
   nativeBuildInputs = [
@@ -53,17 +53,19 @@ stdenv.mkDerivation (finalAttrs: {
   preCheck = ''
     patchShebangs misc/
     patchShebangs test/
-    sed -i -e 's|/bin/bash|${bash}/bin/bash|' test/test.pl
   '';
 
   enableParallelBuilding = true;
 
   doCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Tools for manipulating BCF2/VCF/gVCF format, SNP and short indel sequence variants";
     license = lib.licenses.mit;
-    homepage = "http://www.htslib.org/";
+    homepage = "https://www.htslib.org/";
+    changelog = "https://github.com/samtools/bcftools/releases/tag/${finalAttrs.src.tag}";
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.mimame ];
   };
