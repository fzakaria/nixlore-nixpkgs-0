From: "Jade Wilk" <p.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib45d: patch in missing stringstream sstream import for gcc 15.3+
Date: Wed, 07 Oct 2026 16:04:57 +0000
Message-ID: <571386.patch.7c0e792f59c6@nixpkgs.nixlore.dev>
In-Reply-To: <571386@nixpkgs.nixlore.dev>
References: <571386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571386/commits/7c0e792f59c6b7c5dfc3f3a674c49d2e6020fcf7
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3d319bcad95d879a37ddb54b29629351794f95cc)
---
 pkgs/by-name/li/lib45d/package.nix        |  5 +++++
 pkgs/by-name/li/lib45d/stringstream.patch | 21 +++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/li/lib45d/stringstream.patch

diff --git a/pkgs/by-name/li/lib45d/package.nix b/pkgs/by-name/li/lib45d/package.nix
index 1f8ae382651a..44094fefe44a 100644
--- a/pkgs/by-name/li/lib45d/package.nix
+++ b/pkgs/by-name/li/lib45d/package.nix
@@ -14,6 +14,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-N/HC1OJe1Oa66KFdbIwIcCbV4Fi6FPSi0+KAtKJSjds=";
   };
 
+  patches = [
+    # https://github.com/45Drives/lib45d/pull/5
+    ./stringstream.patch
+  ];
+
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/by-name/li/lib45d/stringstream.patch b/pkgs/by-name/li/lib45d/stringstream.patch
new file mode 100644
index 000000000000..853c12b74b65
--- /dev/null
+++ b/pkgs/by-name/li/lib45d/stringstream.patch
@@ -0,0 +1,21 @@
+From 86ee85cd8723891a30a5ff5c080d5344816bbb99 Mon Sep 17 00:00:00 2001
+From: Jade Wilk <p.wilk@student.reading.ac.uk>
+Date: Mon, 21 Sep 2026 00:59:20 +0100
+Subject: [PATCH] minor: add missing bytes stringstream import
+
+---
+ src/impl/bytes.cpp | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/impl/bytes.cpp b/src/impl/bytes.cpp
+index 1dac914..a635fca 100644
+--- a/src/impl/bytes.cpp
++++ b/src/impl/bytes.cpp
+@@ -25,6 +25,7 @@
+ #include <cstdint>
+ #include <iomanip>
+ #include <regex>
++#include <sstream>
+ 
+ ffd::Bytes::Bytes(const std::string &str) {
+ 	set(str);
