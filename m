From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kakasi: fix build with gettext 0.25
Date: Thu, 17 Jul 2025 03:35:56 +0000
Message-ID: <425985.patch.504223bec558@nixpkgs.nixlore.dev>
In-Reply-To: <425985@nixpkgs.nixlore.dev>
References: <425985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425985/commits/504223bec5586385cafe4be9a07c60b09646413d
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kakasi/gettext-0.25.patch | 16 ++++++++++++++++
 pkgs/by-name/ka/kakasi/package.nix        |  1 +
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/ka/kakasi/gettext-0.25.patch

diff --git a/pkgs/by-name/ka/kakasi/gettext-0.25.patch b/pkgs/by-name/ka/kakasi/gettext-0.25.patch
new file mode 100644
index 000000000000..4657ce8ad7c1
--- /dev/null
+++ b/pkgs/by-name/ka/kakasi/gettext-0.25.patch
@@ -0,0 +1,16 @@
+diff --git a/configure.in b/configure.in
+index e865b04..478b689 100644
+--- a/configure.in
++++ b/configure.in
+@@ -3,8 +3,11 @@ dnl $Id: configure.in,v 1.23 2014-03-18 06:33:20 knok Exp $
+ 
+ AC_INIT
+ AC_CONFIG_SRCDIR([src/kakasi.c])
++AC_CONFIG_MACRO_DIRS([m4])
+ AC_PREREQ([2.50])
+ AM_INIT_AUTOMAKE(kakasi, 2.3.6)
++AM_GNU_GETTEXT_VERSION([0.21])
++AM_GNU_GETTEXT([external])
+ 
+ AM_MAINTAINER_MODE
+ 
diff --git a/pkgs/by-name/ka/kakasi/package.nix b/pkgs/by-name/ka/kakasi/package.nix
index c5623479ae04..cf05aad7a9cc 100644
--- a/pkgs/by-name/ka/kakasi/package.nix
+++ b/pkgs/by-name/ka/kakasi/package.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
       url = "https://src.fedoraproject.org/rpms/kakasi/raw/4756771/f/kakasi-configure-c99.patch";
       hash = "sha256-XPIp/+AR6K84lv606aRHPQwia/1K3rt/7KSo0V0ZQ5o=";
     })
+    ./gettext-0.25.patch
   ];
 
   postPatch = ''
