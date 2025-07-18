From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] librda: Apply patch to use proper gettext
Date: Fri, 18 Jul 2025 22:17:52 +0000
Message-ID: <426506.patch.0d0645a176e9@nixpkgs.nixlore.dev>
In-Reply-To: <426506@nixpkgs.nixlore.dev>
References: <426506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426506/commits/0d0645a176e9bd9994b3937e82ea1fe8bf2fbb97
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...ettext-is-deprecated-use-regular-get.patch | 26 +++++++++++++++++++
 pkgs/by-name/li/librda/package.nix            |  6 +++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/li/librda/1001-configure-GLib-gettext-is-deprecated-use-regular-get.patch

diff --git a/pkgs/by-name/li/librda/1001-configure-GLib-gettext-is-deprecated-use-regular-get.patch b/pkgs/by-name/li/librda/1001-configure-GLib-gettext-is-deprecated-use-regular-get.patch
new file mode 100644
index 000000000000..c5bf9311ea27
--- /dev/null
+++ b/pkgs/by-name/li/librda/1001-configure-GLib-gettext-is-deprecated-use-regular-get.patch
@@ -0,0 +1,26 @@
+From 08208a1193d10903bd291c4993bdcd4203c20780 Mon Sep 17 00:00:00 2001
+From: OPNA2608 <opna2608@protonmail.com>
+Date: Wed, 16 Jul 2025 20:34:38 +0200
+Subject: [PATCH] configure: GLib gettext is deprecated, use regular gettext
+
+---
+ configure.ac | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/configure.ac b/configure.ac
+index 0a50ed8..8e30d7b 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -90,7 +90,8 @@ GETTEXT_PACKAGE=librda
+ AC_DEFINE_UNQUOTED(GETTEXT_PACKAGE, "$GETTEXT_PACKAGE",
+ 		   [The gettext translation domain])
+ AC_SUBST(GETTEXT_PACKAGE)
+-AM_GLIB_GNU_GETTEXT
++AM_GNU_GETTEXT([external])
++AM_GNU_GETTEXT_VERSION([0.21])
+ 
+ AC_CONFIG_FILES([
+ Makefile
+-- 
+2.49.0
+
diff --git a/pkgs/by-name/li/librda/package.nix b/pkgs/by-name/li/librda/package.nix
index bcd94265fb16..8eb42735a93f 100644
--- a/pkgs/by-name/li/librda/package.nix
+++ b/pkgs/by-name/li/librda/package.nix
@@ -28,6 +28,12 @@ stdenv.mkDerivation (finalAttrs: {
     "bin"
   ];
 
+  patches = [
+    # Use proper gettext instead of GLib macros
+    # Remove when https://github.com/ArcticaProject/librda/pull/10 merged & in release
+    ./1001-configure-GLib-gettext-is-deprecated-use-regular-get.patch
+  ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
