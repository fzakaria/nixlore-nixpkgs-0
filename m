From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] inormalize: unstable-2014-10-21 -> 1.2.00-unstable-2023-01-19
Date: Sun, 30 Nov 2025 10:52:13 +0000
Message-ID: <466531.patch.dbc45029194c@nixpkgs.nixlore.dev>
In-Reply-To: <466531@nixpkgs.nixlore.dev>
References: <466531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466531/commits/dbc45029194cc0c4633fa02516021053f998b4ea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8f29f5abb64ab20c83be890bc0384dcd1c83a8dd)
---
 .../by-name/in/inormalize/lgmask-interp.patch | 10 -------
 .../inormalize/nu_correct_norm-interp.patch   | 10 -------
 pkgs/by-name/in/inormalize/package.nix        | 30 ++++++++-----------
 3 files changed, 13 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/in/inormalize/lgmask-interp.patch
 delete mode 100644 pkgs/by-name/in/inormalize/nu_correct_norm-interp.patch

diff --git a/pkgs/by-name/in/inormalize/lgmask-interp.patch b/pkgs/by-name/in/inormalize/lgmask-interp.patch
deleted file mode 100644
index 953bce9a1848..000000000000
--- a/pkgs/by-name/in/inormalize/lgmask-interp.patch
+++ /dev/null
@@ -1,10 +0,0 @@
-diff --git a/lgmask.in b/lgmask.in
-index 17dbe4d..2195d91 100644
---- a/lgmask.in
-+++ b/lgmask.in
-@@ -1,4 +1,4 @@
--#! @PERL@
-+#! /usr/bin/env perl
- 
- #---------------------------------------------------------------------------
- #@COPYRIGHT :
diff --git a/pkgs/by-name/in/inormalize/nu_correct_norm-interp.patch b/pkgs/by-name/in/inormalize/nu_correct_norm-interp.patch
deleted file mode 100644
index 75dc46a799ce..000000000000
--- a/pkgs/by-name/in/inormalize/nu_correct_norm-interp.patch
+++ /dev/null
@@ -1,10 +0,0 @@
-diff --git a/nu_correct_norm.in b/nu_correct_norm.in
-index 1dc84ac..1bc6235 100644
---- a/nu_correct_norm.in
-+++ b/nu_correct_norm.in
-@@ -1,4 +1,4 @@
--#! @PERL@
-+#! /usr/bin/perl
-  
- #---------------------------------------------------------------------------
- #@COPYRIGHT :
diff --git a/pkgs/by-name/in/inormalize/package.nix b/pkgs/by-name/in/inormalize/package.nix
index f087fe12eb7d..57c19f6d98ca 100644
--- a/pkgs/by-name/in/inormalize/package.nix
+++ b/pkgs/by-name/in/inormalize/package.nix
@@ -11,38 +11,34 @@
 
 stdenv.mkDerivation {
   pname = "inormalize";
-  version = "unstable-2014-10-21";
+  version = "1.2.00-unstable-2023-01-19";
 
   src = fetchFromGitHub {
     owner = "BIC-MNI";
     repo = "inormalize";
-    rev = "79cea9cdfe7b99abfd40afda89ab2253b596ad2f";
-    sha256 = "1ahqv5q0ljvji99a5q8azjkdf6bgp6nr8lwivkqwqs3jm0k5clq7";
+    rev = "4928e573165d76551c3d273ccf0c46f4fbab11fc";
+    hash = "sha256-ZxTsPBsaL/5BWC7ew57um8LPb96hytI30JE8saBBNw8=";
   };
 
-  patches = [
-    ./lgmask-interp.patch
-    ./nu_correct_norm-interp.patch
-  ];
-
   postPatch = ''
-    substituteInPlace inormalize.cc \
-      --replace "clamp" "::clamp"
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 3.1)" "CMAKE_MINIMUM_REQUIRED(VERSION 3.10)"
   '';
 
   nativeBuildInputs = [
     cmake
     makeWrapper
   ];
+
   buildInputs = [
     libminc
     ebtks
-  ];
-  propagatedBuildInputs = with perlPackages; [
+  ]
+  ++ (with perlPackages; [
     perl
     GetoptTabular
     MNI-Perllib
-  ];
+  ]);
 
   cmakeFlags = [
     "-DLIBMINC_DIR=${libminc}/lib/cmake"
@@ -55,11 +51,11 @@ stdenv.mkDerivation {
     done
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/BIC-MNI/inormalize";
     description = "Program to normalize intensity of MINC files";
-    maintainers = with maintainers; [ bcdarwin ];
-    platforms = platforms.unix;
-    license = licenses.free;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.free;
   };
 }
