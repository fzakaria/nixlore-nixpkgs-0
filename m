From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.scipy: remove xcbuild from build dependencies
Date: Fri, 24 Apr 2026 16:13:51 +0000
Message-ID: <513115.patch.4f7e27e50fb3@nixpkgs.nixlore.dev>
In-Reply-To: <513115@nixpkgs.nixlore.dev>
References: <513115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513115/commits/4f7e27e50fb352239154c19e4ebfcfac22c9646a
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was used only to get the current sdk version, which we already know in nix
code.
---
 pkgs/development/python-modules/scipy/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 6028e3bf713c..cdecd986e4ef 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -16,7 +16,6 @@
   pythran,
   pkg-config,
   setuptools,
-  xcbuild,
 
   # buildInputs
   # Upstream has support for using Darwin's Accelerate package. However this
@@ -78,6 +77,12 @@ buildPythonPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "numpy>=2.0.0,<2.7" numpy
+  ''
+  + lib.optionalString (stdenv.hostPlatform.isDarwin) ''
+    substituteInPlace scipy/meson.build \
+      --replace-fail "r = run_command('xcrun', '-sdk', 'macosx', '--show-sdk-version', check: true)" ""
+    substituteInPlace scipy/meson.build \
+      --replace-fail "sdkVersion = r.stdout().strip()" "sdkVersion = '${stdenv.hostPlatform.darwinSdkVersion}'"
   '';
 
   build-system = [
@@ -88,13 +93,6 @@ buildPythonPackage (finalAttrs: {
     pythran
     pkg-config
     setuptools
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Minimal version required according to:
-    # https://github.com/scipy/scipy/blob/v1.16.0/scipy/meson.build#L238-L244
-    (xcbuild.override {
-      sdkVer = "13.3";
-    })
   ];
 
   buildInputs = [
