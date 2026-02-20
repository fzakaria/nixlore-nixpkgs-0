From: "David Falk" <spreetin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsmb2: init at 6.2
Date: Fri, 20 Feb 2026 17:10:53 +0000
Message-ID: <492526.patch.9c3648292120@nixpkgs.nixlore.dev>
In-Reply-To: <492526@nixpkgs.nixlore.dev>
References: <492526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492526/commits/9c3648292120d50754e346769ff68ce3da5614d8
X-GitHub-Login: spreetin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/li/libsmb2/package.nix

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>

Update pkgs/by-name/li/libsmb2/package.nix

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libsmb2/fix_version.patch | 14 +++++++++
 pkgs/by-name/li/libsmb2/package.nix       | 35 +++++++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/li/libsmb2/fix_version.patch
 create mode 100644 pkgs/by-name/li/libsmb2/package.nix

diff --git a/pkgs/by-name/li/libsmb2/fix_version.patch b/pkgs/by-name/li/libsmb2/fix_version.patch
new file mode 100644
index 000000000000..fb4af04ce4f5
--- /dev/null
+++ b/pkgs/by-name/li/libsmb2/fix_version.patch
@@ -0,0 +1,14 @@
+--- a/CMakeLists.txt	2026-02-16 12:09:21.737951500 +0100
++++ b/CMakeLists.txt	2026-02-16 12:09:47.681936339 +0100
+@@ -29,9 +29,9 @@
+   else()
+     project(libsmb2
+             LANGUAGES C
+-            VERSION 6.1.0
++            VERSION 6.2.0
+     )  
+-    set(VERSION 6.1.0)
++    set(VERSION 6.2.0)
+     set(PACKAGE "libsmb2")
+     set(PACKAGE_BUGREPORT "ronniesahlberg@gmail.com")
+     set(PACKAGE_NAME "libsmb2")
diff --git a/pkgs/by-name/li/libsmb2/package.nix b/pkgs/by-name/li/libsmb2/package.nix
new file mode 100644
index 000000000000..4862bac9a14e
--- /dev/null
+++ b/pkgs/by-name/li/libsmb2/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  krb5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libsmb2";
+  version = "6.2";
+
+  src = fetchFromGitHub {
+    owner = "sahlberg";
+    repo = "libsmb2";
+    tag = "libsmb2-${finalAttrs.version}";
+    hash = "sha256-2leW52nOtRo+jYdU0LhM2Qt0teimJg3QXxXVEydtKtQ=";
+  };
+
+  patches = [ ./fix_version.patch ];
+
+  nativeBuildInputs = [ cmake ];
+
+  postInstall = ''
+    mv $out/lib/cmake/libsmb2/libsmb2-config-version.cmake $out/lib/cmake/libsmb2/libsmb2-config.cmake
+  '';
+
+  meta = {
+    description = "Userspace client/server library for accessing or serving SMB2/SMB3 shares on a network";
+    homepage = "https://github.com/sahlberg/libsmb2";
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ spreetin ];
+    platforms = lib.platforms.linux;
+  };
+})
