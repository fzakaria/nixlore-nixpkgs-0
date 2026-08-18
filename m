From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liborigin: init at 3.0.4
Date: Tue, 18 Aug 2026 20:34:05 +0000
Message-ID: <554055.patch.1b389db19928@nixpkgs.nixlore.dev>
In-Reply-To: <554055@nixpkgs.nixlore.dev>
References: <554055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554055/commits/1b389db19928ff0a26366ceabdd1281c1ddbec3d
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../liborigin/001-fix-pkg-config-file.patch   | 14 +++++++
 pkgs/by-name/li/liborigin/package.nix         | 38 +++++++++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/li/liborigin/001-fix-pkg-config-file.patch
 create mode 100644 pkgs/by-name/li/liborigin/package.nix

diff --git a/pkgs/by-name/li/liborigin/001-fix-pkg-config-file.patch b/pkgs/by-name/li/liborigin/001-fix-pkg-config-file.patch
new file mode 100644
index 000000000000..76f658f3752d
--- /dev/null
+++ b/pkgs/by-name/li/liborigin/001-fix-pkg-config-file.patch
@@ -0,0 +1,14 @@
+diff --git a/liborigin.pc.in b/liborigin.pc.in
+index 80cd898..69d6b8f 100644
+--- a/liborigin.pc.in
++++ b/liborigin.pc.in
+@@ -1,7 +1,7 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
+ 
+ Name: liborigin
+ Description: Library for reading OriginLab files
\ No newline at end of file
diff --git a/pkgs/by-name/li/liborigin/package.nix b/pkgs/by-name/li/liborigin/package.nix
new file mode 100644
index 000000000000..bf0e1c3fd5fd
--- /dev/null
+++ b/pkgs/by-name/li/liborigin/package.nix
@@ -0,0 +1,38 @@
+{
+  stdenv,
+  fetchurl,
+  cmake,
+  lib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "liborigin";
+  version = "3.0.4";
+
+  src = fetchurl {
+    url = "https://sourceforge.net/projects/liborigin/files/liborigin/3.0/liborigin-${finalAttrs.version}.tar.gz";
+    hash = "sha256-sb819y45iSrTUb7Uo+ckrubPpnMoHeoseMzrkEKnTlc=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  patches = [
+    ./001-fix-pkg-config-file.patch
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    description = "Library for reading OriginLab OPJ project files";
+    homepage = "https://sourceforge.net/projects/liborigin";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      AhmedAmr
+    ];
+    teams = with lib.teams; [ ngi ];
+    platforms = lib.platforms.all;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+  };
+})
