From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pam_mount: 2.22 -> 2.23
Date: Mon, 23 Nov 2026 02:19:42 +0000
Message-ID: <591941.patch.a721f7df099c@nixpkgs.nixlore.dev>
In-Reply-To: <591941@nixpkgs.nixlore.dev>
References: <591941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591941/commits/a721f7df099ce0fdf92ffa459329fc00a5e25e9f
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pam_mount/package.nix         |  5 ++--
 .../resolve_build_failure_with_gcc-13.patch   | 24 -------------------
 2 files changed, 2 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/pa/pam_mount/resolve_build_failure_with_gcc-13.patch

diff --git a/pkgs/by-name/pa/pam_mount/package.nix b/pkgs/by-name/pa/pam_mount/package.nix
index dd5dc5c698e6..6ecce8478f06 100644
--- a/pkgs/by-name/pa/pam_mount/package.nix
+++ b/pkgs/by-name/pa/pam_mount/package.nix
@@ -17,18 +17,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pam_mount";
-  version = "2.22";
+  version = "2.23";
 
   src = fetchFromCodeberg {
     tag = "v${finalAttrs.version}";
     owner = "jengelh";
     repo = "pam_mount";
-    hash = "sha256-13vAYIulkOdq0u6xyYgVFmFo31yLmL5Ip79ZTo3Zhn0=";
+    hash = "sha256-Ds7eiQXLqCMYewk+MkZTBZ8dWlJo5avp0nKPj3nuRHw=";
   };
 
   patches = [
     ./insert_utillinux_path_hooks.patch
-    ./resolve_build_failure_with_gcc-13.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/pa/pam_mount/resolve_build_failure_with_gcc-13.patch b/pkgs/by-name/pa/pam_mount/resolve_build_failure_with_gcc-13.patch
deleted file mode 100644
index e0b09cff52cc..000000000000
--- a/pkgs/by-name/pa/pam_mount/resolve_build_failure_with_gcc-13.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From 64dfcc87ccb6f7b0243b206524f7ea9aa9c59bc8 Mon Sep 17 00:00:00 2001
-From: Jan Engelhardt <jengelh@inai.de>
-Date: Thu, 30 Oct 2025 12:22:01 +0100
-Subject: [PATCH] build: resolve build failure with gcc-13
-
-nullptr is a C23-ism.
----
- src/pam_mount.h | 3 +++
- 1 file changed, 3 insertions(+)
-
-diff --git a/src/pam_mount.h b/src/pam_mount.h
-index 61395f7..f547d8c 100644
---- a/src/pam_mount.h
-+++ b/src/pam_mount.h
-@@ -14,6 +14,9 @@
- #else
- #	define EXPORT_SYMBOL
- #endif
-+#if defined(__STDC_VERSION__) && __STDC_VERSION__ < 202300L
-+#	define nullptr NULL
-+#endif
- 
- #define sizeof_z(x) (sizeof(x) - 1)
- 
