From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnf5: fix build, modernize
Date: Wed, 11 Nov 2026 22:04:40 +0000
Message-ID: <586930.patch.10a1d80d3fc0@nixpkgs.nixlore.dev>
In-Reply-To: <586930@nixpkgs.nixlore.dev>
References: <586930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586930/commits/10a1d80d3fc09076aacd9e0a1b6abd138854fcc1
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnf5/package.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dnf5/package.nix b/pkgs/by-name/dn/dnf5/package.nix
index 0e60f995a80b..da339fac103a 100644
--- a/pkgs/by-name/dn/dnf5/package.nix
+++ b/pkgs/by-name/dn/dnf5/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch2,
   fetchFromGitHub,
   appstream,
   cmake,
@@ -50,6 +51,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-7TWCPX7WmGWcDZ3wNaVnwIB5IDyeSzyjuPNAN3ecpdM=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      # https://github.com/rpm-software-management/dnf5/issues/3033
+      # https://github.com/rpm-software-management/dnf5/pull/3034
+      name = "make-weror-overridable-from-cmdline.patch";
+      url = "https://github.com/rpm-software-management/dnf5/commit/a974a0bb759289a191f46b37ed9c7f1acc14c7d9.patch?full_index=1";
+      hash = "sha256-OMJZPjGZ0d4hYVMHwyGMg0DUeQTf9hxvU3479zTBcqs=";
+    })
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     createrepo_c
@@ -57,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     help2man
     pkg-config
+    rpm
     sphinx
   ]
   ++ (with python3Packages; [
@@ -86,9 +101,6 @@ stdenv.mkDerivation (finalAttrs: {
     zchunk
   ];
 
-  # workaround for https://gcc.gnu.org/bugzilla/show_bug.cgi?id=105329
-  env.NIX_CFLAGS_COMPILE = "-Wno-restrict -Wno-maybe-uninitialized";
-
   cmakeFlags = [
     (lib.cmakeBool "WITH_PERL5" false)
     (lib.cmakeBool "WITH_PYTHON3" false)
@@ -103,6 +115,9 @@ stdenv.mkDerivation (finalAttrs: {
     #  because the absolute path is interpreted with root at $out).
     (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
     (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    # Upstream treats warnings as errors by default, but we don't want mere
+    # warnings, for example from a dependency, to abort the build.
+    "--compile-no-warning-as-error"
   ];
 
   postBuild = ''
