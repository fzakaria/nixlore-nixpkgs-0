From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tradcpp: 0.5.2 -> 0.5.3
Date: Tue, 02 Sep 2025 03:57:53 +0000
Message-ID: <439414.patch.775d1c06c32d@nixpkgs.nixlore.dev>
In-Reply-To: <439414@nixpkgs.nixlore.dev>
References: <439414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439414/commits/775d1c06c32da00a188671dd0e6eac7ab5c32009
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tradcpp/aarch64.patch | 12 ------------
 pkgs/by-name/tr/tradcpp/package.nix   | 20 +++++++++-----------
 2 files changed, 9 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/by-name/tr/tradcpp/aarch64.patch

diff --git a/pkgs/by-name/tr/tradcpp/aarch64.patch b/pkgs/by-name/tr/tradcpp/aarch64.patch
deleted file mode 100644
index ef7ad9828ace..000000000000
--- a/pkgs/by-name/tr/tradcpp/aarch64.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff a/config.h b/config.h
---- a/config.h
-+++ b/config.h
-@@ -124,6 +124,8 @@
- #define CONFIG_CPU "__ppc64__"
- #elif defined(__ARM__)
- #define CONFIG_CPU "__ARM__"
-+#elif defined(__aarch64__)
-+#define CONFIG_CPU "__aarch64__"
- #else
- /* let it go */
- #endif
diff --git a/pkgs/by-name/tr/tradcpp/package.nix b/pkgs/by-name/tr/tradcpp/package.nix
index bba9e0501e90..f3bbd64eec14 100644
--- a/pkgs/by-name/tr/tradcpp/package.nix
+++ b/pkgs/by-name/tr/tradcpp/package.nix
@@ -2,26 +2,24 @@
   lib,
   stdenv,
   fetchurl,
-  autoconf,
+  autoreconfHook,
 }:
 
 stdenv.mkDerivation rec {
   pname = "tradcpp";
-  version = "0.5.2";
+  version = "0.5.3";
 
   src = fetchurl {
-    url = "https://ftp.netbsd.org/pub/NetBSD/misc/dholland/${pname}-${version}.tar.gz";
-    sha256 = "1h2bwxwc13rz3g2236l89hm47f72hn3m4h7wjir3j532kq0m68bc";
+    url = "https://ftp.netbsd.org/pub/NetBSD/misc/dholland/tradcpp-${version}.tar.gz";
+    hash = "sha256-4XufQs90s2DVaRvFn7U/N+QVgcRbdfzWS7ll5eL+TF4=";
   };
 
-  strictDeps = true;
   # tradcpp only comes with BSD-make Makefile; the patch adds configure support
-  nativeBuildInputs = [ autoconf ];
-  preConfigure = "autoconf";
-  patches = [
-    ./tradcpp-configure.patch
-    ./aarch64.patch
-  ];
+  patches = [ ./tradcpp-configure.patch ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ autoreconfHook ];
 
   meta = with lib; {
     description = "Traditional (K&R-style) C macro preprocessor";
