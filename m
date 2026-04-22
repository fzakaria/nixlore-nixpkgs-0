From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] qalculate-gtk: switched to a patch-based fix
Date: Wed, 22 Apr 2026 22:00:52 +0000
Message-ID: <512556.patch.efcf03df083f@nixpkgs.nixlore.dev>
In-Reply-To: <512556@nixpkgs.nixlore.dev>
References: <512556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512556/commits/efcf03df083fb0180cf0623faf87fa7fd6d72964
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qa/qalculate-gtk/mac-platform.patch |  5 +++++
 pkgs/by-name/qa/qalculate-gtk/package.nix        | 14 ++++----------
 2 files changed, 9 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/qa/qalculate-gtk/mac-platform.patch

diff --git a/pkgs/by-name/qa/qalculate-gtk/mac-platform.patch b/pkgs/by-name/qa/qalculate-gtk/mac-platform.patch
new file mode 100644
index 000000000000..19e393643546
--- /dev/null
+++ b/pkgs/by-name/qa/qalculate-gtk/mac-platform.patch
@@ -0,0 +1,5 @@
+--- a/configure.ac
++++ b/configure.ac
+@@ -1 +1 @@
+-AM_CONDITIONAL(PLATFORM_MACOS, test "$build_macos" = "yes")
++AM_CONDITIONAL(PLATFORM_MACOS, test "$build_mac" = "yes")
diff --git a/pkgs/by-name/qa/qalculate-gtk/package.nix b/pkgs/by-name/qa/qalculate-gtk/package.nix
index b2668b14070d..49f0e0139296 100644
--- a/pkgs/by-name/qa/qalculate-gtk/package.nix
+++ b/pkgs/by-name/qa/qalculate-gtk/package.nix
@@ -25,16 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   hardeningDisable = [ "format" ];
 
-  # TODO: Remove these patches when updating to 5.11 (See https://github.com/Qalculate/qalculate-gtk/pull/705)
-  postPatch = ''
-    substituteInPlace configure.ac \
-      --replace-fail 'AM_CONDITIONAL(PLATFORM_MACOS, test "$build_macos" = "yes")' \
-                     'AM_CONDITIONAL(PLATFORM_MACOS, test "$build_mac" = "yes")'
-
-    substituteInPlace src/Makefile.am \
-      --replace-fail '$(GTK_MAC_CFLAGS)' '@GTK_MAC_CFLAGS@' \
-      --replace-fail '$(GTK_MAC_LIBS)' '@GTK_MAC_LIBS@'
-  '';
+  # TODO: Remove this patch when updating to 5.11 (See https://github.com/Qalculate/qalculate-gtk/pull/705)
+  patches = [
+    ./mac-platform.patch
+  ];
 
   nativeBuildInputs = [
     pkg-config
