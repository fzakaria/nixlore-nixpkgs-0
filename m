From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icu78: init at 78.1
Date: Mon, 05 Jan 2026 14:38:42 +0000
Message-ID: <477173.patch.393ced0edc28@nixpkgs.nixlore.dev>
In-Reply-To: <477173@nixpkgs.nixlore.dev>
References: <477173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477173/commits/393ced0edc2891df3c27981b24cc79d37e5a9407
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 43c6998c6a3bf2b4d14d24940f0a5b89cb36c564)
---
 pkgs/development/libraries/icu/default.nix  |  4 ++++
 pkgs/development/libraries/icu/make-icu.nix | 10 +++++++---
 pkgs/top-level/all-packages.nix             |  1 +
 3 files changed, 12 insertions(+), 3 deletions(-)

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
index 63580a8111f8..00ba528081ac 100644
--- a/pkgs/development/libraries/icu/make-icu.nix
+++ b/pkgs/development/libraries/icu/make-icu.nix
@@ -30,9 +30,13 @@ let
 
   baseAttrs = {
     src = fetchurl {
-      url = "https://github.com/unicode-org/icu/releases/download/release-${release}/icu4c-${
-        lib.replaceStrings [ "." ] [ "_" ] version
-      }-src.tgz";
+      url =
+        if lib.versionAtLeast version "78.1" then
+          "https://github.com/unicode-org/icu/releases/download/release-${version}/icu4c-${version}-sources.tgz"
+        else
+          "https://github.com/unicode-org/icu/releases/download/release-${release}/icu4c-${
+            lib.replaceStrings [ "." ] [ "_" ] version
+          }-src.tgz";
       inherit hash;
     };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98cb9286e70e..46264b059060 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7492,6 +7492,7 @@ with pkgs;
     icu75
     icu76
     icu77
+    icu78
     ;
 
   icu = icu76;
