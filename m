From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] wibo: 0.6.14 -> 0.7.0
Date: Thu, 10 Dec 2026 17:37:05 +0000
Message-ID: <600436.patch.a647a9ad406f@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/a647a9ad406f6d3d992e20b0073334b191640fac
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wibo now uses mimalloc for allocation, and the fetchcontent call must be
overridden using FETCHCONTENT_TRY_FIND_PACKAGE_MODE.
---
 pkgs/by-name/wi/wibo/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wibo/package.nix b/pkgs/by-name/wi/wibo/package.nix
index 6d8e78f9c6fb..98acb8cf54ea 100644
--- a/pkgs/by-name/wi/wibo/package.nix
+++ b/pkgs/by-name/wi/wibo/package.nix
@@ -8,6 +8,7 @@ let
     cmake
     fetchFromGitHub
     fetchzip
+    mimalloc
     srcOnly
     stdenv
     unzip
@@ -15,13 +16,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "wibo";
-  version = "0.6.14";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "decompals";
     repo = "wibo";
     rev = finalAttrs.version;
-    hash = "sha256-6YcraHBFWmm8TBfuFHbM9jGvUm9KvTOplJrFSTQkt70=";
+    hash = "sha256-PEqfvpS3p8Zooee7k59SN2UiSZWfITuB/VULIrfup4w=";
   };
 
   nativeBuildInputs = [
@@ -29,6 +30,14 @@ stdenv.mkDerivation (finalAttrs: {
     unzip
   ];
 
+  buildInputs = [
+    mimalloc
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "FETCHCONTENT_TRY_FIND_PACKAGE_MODE" "ALWAYS")
+  ];
+
   doCheck = false;
   # Test step from https://github.com/decompals/wibo/blob/main/.github/workflows/ci.yml
   checkPhase =
