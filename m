From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] harfbuzz: 14.5.1 -> 15.2.0
Date: Sat, 07 Nov 2026 11:36:31 +0000
Message-ID: <584393.patch.39e658e86380@nixpkgs.nixlore.dev>
In-Reply-To: <584393@nixpkgs.nixlore.dev>
References: <584393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584393/commits/39e658e8638040f5e8cd2da6589e04961253bda9
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:

https://github.com/harfbuzz/harfbuzz/releases/tag/14.6.0
https://github.com/harfbuzz/harfbuzz/releases/tag/15.0.0
https://github.com/harfbuzz/harfbuzz/releases/tag/15.1.0
https://github.com/harfbuzz/harfbuzz/releases/tag/15.2.0
---
 .../ha/harfbuzz/fix-disabled-vector-tests.patch       | 11 -----------
 pkgs/by-name/ha/harfbuzz/package.nix                  |  9 +++------
 2 files changed, 3 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/by-name/ha/harfbuzz/fix-disabled-vector-tests.patch

diff --git a/pkgs/by-name/ha/harfbuzz/fix-disabled-vector-tests.patch b/pkgs/by-name/ha/harfbuzz/fix-disabled-vector-tests.patch
deleted file mode 100644
index d66c07623419..000000000000
--- a/pkgs/by-name/ha/harfbuzz/fix-disabled-vector-tests.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff --git a/test/meson.build b/test/meson.build
---- a/test/meson.build
-+++ b/test/meson.build
-@@ -4,5 +4,7 @@ subdir('threads')
- if not get_option('utilities').disabled()
- subdir('subset')
- subdir('shape')
-+if not get_option('vector').disabled()
- subdir('vector')
- endif
-+endif
diff --git a/pkgs/by-name/ha/harfbuzz/package.nix b/pkgs/by-name/ha/harfbuzz/package.nix
index 6cf181365a8e..9876942b8092 100644
--- a/pkgs/by-name/ha/harfbuzz/package.nix
+++ b/pkgs/by-name/ha/harfbuzz/package.nix
@@ -38,20 +38,17 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "harfbuzz${lib.optionalString withIcu "-icu"}";
-  version = "14.5.1";
+  version = "15.2.0";
 
   src = fetchurl {
     url = "https://github.com/harfbuzz/harfbuzz/releases/download/${finalAttrs.version}/harfbuzz-${finalAttrs.version}.tar.xz";
-    hash = "sha256-fi+k6MfJjo2BQGcfV3JUKvqqaszPvXRlBohrbYX3+NY=";
+    hash = "sha256-4uxJCQdEODzb59+AjBztqvugape+jcQhH+VGulhfEss=";
   };
 
   # This test fails reliably when executed through mesonCheckPhase but passes with
   # a direct 'meson test' checkPhase, the validated symbols are fine but msan is not happy
   # skipping this for now as it is not relevant for the packaging
-  patches = [
-    ./disable-check-symbols-test.patch
-    ./fix-disabled-vector-tests.patch
-  ];
+  patches = [ ./disable-check-symbols-test.patch ];
 
   postPatch = ''
     patchShebangs src/*.py test
