From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nrsc5: 1.0 -> 3.0.1
Date: Wed, 03 Sep 2025 12:53:56 +0000
Message-ID: <439848.patch.2ab0b7c2dd4d@nixpkgs.nixlore.dev>
In-Reply-To: <439848@nixpkgs.nixlore.dev>
References: <439848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439848/commits/2ab0b7c2dd4d08dd1663aaa9e9179d529f81d942
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nr/nrsc5/package.nix | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/nr/nrsc5/package.nix b/pkgs/by-name/nr/nrsc5/package.nix
index d15f1ca7c413..09dc3fe79498 100644
--- a/pkgs/by-name/nr/nrsc5/package.nix
+++ b/pkgs/by-name/nr/nrsc5/package.nix
@@ -12,24 +12,22 @@
 }:
 let
   src_faad2 = fetchFromGitHub {
-    owner = "dsvensson";
+    owner = "knik0";
     repo = "faad2";
-    rev = "b7aa099fd3220b71180ed2b0bc19dc6209a1b418";
-    sha256 = "0pcw2x9rjgkf5g6irql1j4m5xjb4lxj6468z8v603921bnir71mf";
+    tag = "2.11.2";
+    hash = "sha256-JvmblrmE3doUMUwObBN2b+Ej+CDBWNemBsyYSCXGwo8=";
   };
 
-  version = "1.0";
-
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "nrsc5";
-  inherit version;
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "theori-io";
     repo = "nrsc5";
-    rev = "v${version}";
-    sha256 = "09zzh3h1zzf2lwrbz3i7rif2hw36d9ska8irvxaa9lz6xc1y68pg";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-chLoCXbEQaIrSHLQAm0++NGNYuQNCseSCR37qjXwW04=";
   };
 
   postUnpack = ''
@@ -44,10 +42,6 @@ stdenv.mkDerivation {
     sed -i '/GIT_REPOSITORY/d' CMakeLists.txt
     sed -i '/GIT_TAG/d' CMakeLists.txt
     sed -i "s:set (FAAD2_PREFIX .*):set (FAAD2_PREFIX \"$srcRoot/faad2-prefix\"):" CMakeLists.txt
-    # see https://github.com/dsvensson/faad2/pull/2
-    substituteInPlace $faadSrc/libfaad/pns.c \
-      --replace-fail 'r1_dep = __r1;' 'r1_dep = *__r1;' \
-      --replace-fail 'r2_dep = __r2;' 'r2_dep = *__r2;'
   '';
 
   nativeBuildInputs = [
@@ -75,4 +69,4 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [ markuskowa ];
     mainProgram = "nrsc5";
   };
-}
+})
