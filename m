From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] WIP: darwin eval
Date: Sun, 27 Sep 2026 13:11:18 +0000
Message-ID: <567488.patch.8fcc831dcb7e@nixpkgs.nixlore.dev>
In-Reply-To: <567488@nixpkgs.nixlore.dev>
References: <567488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567488/commits/8fcc831dcb7e6e387b37bb55f89d5f444d73a043
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 03ee665ebcf5fc27f6038f0e18fbb10503c2186d)
---
 pkgs/by-name/at/atf/package.nix        | 15 ++++++++++++---
 pkgs/by-name/li/libpkgconf/package.nix |  6 ++++--
 pkgs/stdenv/darwin/default.nix         |  6 +++++-
 3 files changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
index 4a9a0e178292..7458e3df9d62 100644
--- a/pkgs/by-name/at/atf/package.nix
+++ b/pkgs/by-name/at/atf/package.nix
@@ -3,10 +3,11 @@
   stdenv,
   darwin,
   fetchFromGitHub,
-  fetchpatch,
-  autoreconfHook,
   kyua,
   gitUpdater,
+  autoconf,
+  automake,
+  libtool,
 }:
 
 let
@@ -43,7 +44,15 @@ stdenv'.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+  ];
+
+  preConfigure = ''
+    autoreconf -i
+  '';
 
   configureFlags =
     lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/by-name/li/libpkgconf/package.nix b/pkgs/by-name/li/libpkgconf/package.nix
index 82685483cd77..1ef59d562b60 100644
--- a/pkgs/by-name/li/libpkgconf/package.nix
+++ b/pkgs/by-name/li/libpkgconf/package.nix
@@ -7,7 +7,6 @@
   libtool,
   removeReferencesTo,
   gitUpdater,
-  autoreconfHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,11 +32,14 @@ stdenv.mkDerivation (finalAttrs: {
     autoconf
     libtool
     removeReferencesTo
-    autoreconfHook
   ];
 
   enableParallelBuilding = true;
 
+  preConfigure = ''
+    autoreconf -i
+  '';
+
   # Debian has outputs like these too
   # (https://packages.debian.org/source/bullseye/pkgconf), so it is safe to
   # remove those references
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 83bf9cf58815..9f64308438f6 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -552,6 +552,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
 
         # Use libiconvReal with gettext to break an infinite recursion.
         gettext = super.gettext.override { libiconv = super.libiconvReal; };
+        gettext-runtime = super.gettext-runtime.override { libiconv = super.libiconvReal; };
 
         # Disable grep’s tests for now due to impure locale updates in
         # macOS 15.4 breaking them in the bootstrap.
@@ -561,7 +562,10 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
         libffi = super.libffi.override { doCheck = false; };
 
         # Avoid pulling in a full python and its extra dependencies for the llvm/clang builds.
-        libxml2 = super.libxml2.override { pythonSupport = false; };
+        libxml2 = super.libxml2.override {
+          pythonSupport = false;
+          libiconv = super.libiconvReal;
+        };
 
         # TODO: The Meson tests fail when using pkgconf, as we do in
         # the bootstrap. Remove this once that’s fixed.
