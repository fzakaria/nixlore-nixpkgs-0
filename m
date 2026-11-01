From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashcat: 7.1.2 -> 8.0.0
Date: Sun, 01 Nov 2026 13:11:25 +0000
Message-ID: <581751.patch.7f924395363d@nixpkgs.nixlore.dev>
In-Reply-To: <581751@nixpkgs.nixlore.dev>
References: <581751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581751/commits/7f924395363d7f9c7a21fe290ab2892f61702d89
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hashcat/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ha/hashcat/package.nix b/pkgs/by-name/ha/hashcat/package.nix
index 040b46a7a4b3..f38ab998053e 100644
--- a/pkgs/by-name/ha/hashcat/package.nix
+++ b/pkgs/by-name/ha/hashcat/package.nix
@@ -22,22 +22,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hashcat";
-  version = "7.1.2";
+  version = "8.0.0";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://hashcat.net/files/hashcat-${finalAttrs.version}.tar.gz";
-    hash = "sha256-lUamMm10dTC0T8wHm6utQDBKh/MtPJCAAW1Ys5z8i5Y=";
+    hash = "sha256-1qdTPh4lCiNqi5nQtyXN122P3OdEx+6ssr9CIQ/kdhs=";
   };
 
   postPatch = ''
-     # MACOSX_DEPLOYMENT_TARGET is defined by the enviroment
+     # MACOSX_DEPLOYMENT_TARGET is defined by the environment
      # Remove hardcoded paths on darwin
     substituteInPlace src/Makefile \
       --replace-fail "export MACOSX_DEPLOYMENT_TARGET" "#export MACOSX_DEPLOYMENT_TARGET" \
-      --replace-fail "/usr/bin/ar" "ar" \
       --replace-fail "/usr/bin/sed" "sed" \
       --replace-fail '-i ""' '-i'
   '';
@@ -55,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     perl
     (python3.withPackages (
       ps: with ps; [
-        # leveldb # Required for bitwarden2hashcat.py, broken since python 3.12 https://github.com/NixOS/nixpkgs/pull/342756
+        leveldb # Required for bitwarden2hashcat.py, leveldb-0.201 not supported for interpreter python3.14
         protobuf
         pyasn1
         pycryptodome
