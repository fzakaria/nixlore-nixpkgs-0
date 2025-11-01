From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icu78: init at 78.1
Date: Sat, 01 Nov 2025 21:57:37 +0000
Message-ID: <457645.patch.d0c9d55eebfb@nixpkgs.nixlore.dev>
In-Reply-To: <457645@nixpkgs.nixlore.dev>
References: <457645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457645/commits/d0c9d55eebfbc898d3e0fc3572c122bbdbbdb3b0
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/icu/default.nix  |  4 ++++
 pkgs/development/libraries/icu/make-icu.nix | 12 ++++++++----
 pkgs/top-level/all-packages.nix             |  1 +
 3 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/icu/default.nix b/pkgs/development/libraries/icu/default.nix
index a7c528336a9b..ec5447a751b4 100644
--- a/pkgs/development/libraries/icu/default.nix
+++ b/pkgs/development/libraries/icu/default.nix
@@ -23,6 +23,10 @@ let
   };
 in
 {
+  icu78 = make-icu {
+    version = "78.1";
+    hash = "sha256-Yhf1jKObIxJ2Bc/Gx+DTR1/ksNYxVwETg9cWy0FheIY=";
+  };
   icu77 = make-icu {
     version = "77.1";
     hash = "sha256-WI5DH3cyfDkDH/u4hDwOO8EiwhE3RIX6h9xfP6/yQGE=";
diff --git a/pkgs/development/libraries/icu/make-icu.nix b/pkgs/development/libraries/icu/make-icu.nix
index 0ba9681e26df..d18a5a02bde0 100644
--- a/pkgs/development/libraries/icu/make-icu.nix
+++ b/pkgs/development/libraries/icu/make-icu.nix
@@ -22,7 +22,13 @@ let
 
   pname = "icu4c";
 
-  release = lib.replaceStrings [ "." ] [ "-" ] version;
+  sources =
+    if lib.versionOlder version "78.1" then
+      "${lib.replaceStrings [ "." ] [ "_" ] version}-src"
+    else
+      "${version}-sources";
+  release =
+    if lib.versionOlder version "78.1" then lib.replaceStrings [ "." ] [ "-" ] version else version;
   # To test rc versions of ICU replace the line above with the line below.
   #release = lib.replaceStrings [ "." ] [ "-" ] (
   #  if lib.hasSuffix "rc" version then lib.replaceStrings [ "1" ] [ "" ] version else version
@@ -30,9 +36,7 @@ let
 
   baseAttrs = {
     src = fetchurl {
-      url = "https://github.com/unicode-org/icu/releases/download/release-${release}/icu4c-${
-        lib.replaceStrings [ "." ] [ "_" ] version
-      }-src.tgz";
+      url = "https://github.com/unicode-org/icu/releases/download/release-${release}/icu4c-${sources}.tgz";
       inherit hash;
     };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f8fd9d837a60..c3efe4b0b946 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7562,6 +7562,7 @@ with pkgs;
     icu75
     icu76
     icu77
+    icu78
     ;
 
   icu = icu76;
