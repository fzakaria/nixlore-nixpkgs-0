From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] tradcpp: 0.5.2 -> 0.5.3
Date: Thu, 11 Sep 2025 17:07:57 +0000
Message-ID: <442100.patch.43d0acbc6d43@nixpkgs.nixlore.dev>
In-Reply-To: <442100@nixpkgs.nixlore.dev>
References: <442100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442100/commits/43d0acbc6d43bf2f7d089598976e0d408eecbd84
X-GitHub-Login: qweered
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
