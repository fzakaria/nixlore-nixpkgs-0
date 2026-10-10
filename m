From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nzbget: 26.2 -> 26.3
Date: Sat, 10 Oct 2026 13:10:13 +0000
Message-ID: <572480.patch.338c9f8a13c6@nixpkgs.nixlore.dev>
In-Reply-To: <572480@nixpkgs.nixlore.dev>
References: <572480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572480/commits/338c9f8a13c684e1b5a61df9867d95d3740a86cd
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nz/nzbget/package.nix            | 12 ++++++------
 pkgs/by-name/nz/nzbget/remove-git-usage.patch | 16 ++++++++--------
 2 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/nz/nzbget/package.nix b/pkgs/by-name/nz/nzbget/package.nix
index 5e13e2fd94b2..4cd13e99a1f3 100644
--- a/pkgs/by-name/nz/nzbget/package.nix
+++ b/pkgs/by-name/nz/nzbget/package.nix
@@ -22,25 +22,25 @@ let
   par2TurboSrc = fetchFromGitHub {
     owner = "nzbgetcom";
     repo = "par2cmdline-turbo";
-    rev = "v1.4.0-20260323"; # from cmake/par2-turbo.cmake
-    hash = "sha256-oeQY7GJkaEmxEqJALpjAPFpfq+YsNWv4VajotE25xCI=";
+    rev = "v1.4.0-20260803"; # from cmake/par2-turbo.cmake
+    hash = "sha256-9fggVR2Zb9NgAuuuW5ayCyEF6kaaD7GIlX1BX6psiK0=";
   };
   rapidyencSrc = fetchFromGitHub {
     owner = "nzbgetcom";
     repo = "rapidyenc";
-    rev = "v1.1.1-20260217"; # from cmake/rapidyenc.cmake
-    hash = "sha256-1K0LrB1AhacYS/54eCn+vQFAwP6IUVUrPCqFopojXDE=";
+    rev = "v1.1.1-20260821"; # from cmake/rapidyenc.cmake
+    hash = "sha256-17nny4+BlztfMsLX36wzK/5BP6TMniRgnNbLKvDsNcA=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nzbget";
-  version = "26.2";
+  version = "26.3";
 
   src = fetchFromGitHub {
     owner = "nzbgetcom";
     repo = "nzbget";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-0HNTEpaXD9tpMNsJ5UPPwW/XO2TX0IwibskSjpjvxHw=";
+    hash = "sha256-e8uzUjuVH237G/sajpyL2FYpyN0TcXcJQqV2KOjNFTU=";
   };
 
   patches = [
diff --git a/pkgs/by-name/nz/nzbget/remove-git-usage.patch b/pkgs/by-name/nz/nzbget/remove-git-usage.patch
index 481ea076f230..98e8bf4511d4 100644
--- a/pkgs/by-name/nz/nzbget/remove-git-usage.patch
+++ b/pkgs/by-name/nz/nzbget/remove-git-usage.patch
@@ -1,6 +1,6 @@
-From f0fc5eb48ff3a0e6f350bf1db6388a458a653cf7 Mon Sep 17 00:00:00 2001
+From d8c70bc2306248226cee7915fed76c45e29181b0 Mon Sep 17 00:00:00 2001
 From: Morgan Helton <mhelton@gmail.com>
-Date: Sat, 30 May 2026 06:59:25 -0500
+Date: Sun, 4 Oct 2026 18:54:25 -0500
 Subject: [PATCH] chore: use placeholders for par2-turbo and rapidyenc
 
 ---
@@ -9,7 +9,7 @@ Subject: [PATCH] chore: use placeholders for par2-turbo and rapidyenc
  2 files changed, 2 insertions(+), 10 deletions(-)
 
 diff --git a/cmake/par2-turbo.cmake b/cmake/par2-turbo.cmake
-index 16a80ffa..992bfe79 100644
+index dc06b623..992bfe79 100644
 --- a/cmake/par2-turbo.cmake
 +++ b/cmake/par2-turbo.cmake
 @@ -56,11 +56,7 @@ endif()
@@ -17,7 +17,7 @@ index 16a80ffa..992bfe79 100644
  	par2-turbo
  	PREFIX			par2-turbo
 -	GIT_REPOSITORY	https://github.com/nzbgetcom/par2cmdline-turbo.git
--	GIT_TAG			v1.4.0-20260323
+-	GIT_TAG			v1.4.0-20260803
 -	TLS_VERIFY		TRUE
 -	GIT_SHALLOW		TRUE
 -	GIT_PROGRESS	TRUE
@@ -26,15 +26,15 @@ index 16a80ffa..992bfe79 100644
  	BUILD_BYPRODUCTS ${PAR2_LIBS}
  	CMAKE_ARGS		 ${CMAKE_ARGS}
 diff --git a/cmake/rapidyenc.cmake b/cmake/rapidyenc.cmake
-index 9242efe4..0e8d7527 100644
+index cb17b8c1..17371854 100644
 --- a/cmake/rapidyenc.cmake
 +++ b/cmake/rapidyenc.cmake
-@@ -51,11 +51,7 @@ endif()
+@@ -55,11 +55,7 @@ endif()
  ExternalProject_add(
  	rapidyenc
  	PREFIX			rapidyenc
 -	GIT_REPOSITORY	https://github.com/nzbgetcom/rapidyenc.git
--	GIT_TAG			v1.1.1-20260217
+-	GIT_TAG			v1.1.1-20260821
 -	TLS_VERIFY		TRUE
 -	GIT_SHALLOW		TRUE
 -	GIT_PROGRESS	TRUE
@@ -43,5 +43,5 @@ index 9242efe4..0e8d7527 100644
  	BUILD_BYPRODUCTS ${RAPIDYENC_LIBS}
  	CMAKE_ARGS		 ${CMAKE_ARGS}
 -- 
-2.54.0
+2.55.0
 
