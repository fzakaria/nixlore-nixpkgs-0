From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] harfbuzz: 14.4.0 -> 14.5.1
Date: Wed, 27 May 2026 00:04:37 +0000
Message-ID: <524641.patch.baa8d5f75bbe@nixpkgs.nixlore.dev>
In-Reply-To: <524641@nixpkgs.nixlore.dev>
References: <524641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524641/commits/baa8d5f75bbef384465661c2f10b182322004045
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ha/harfbuzz/fix-disabled-vector-tests.patch       | 11 +++++++++++
 pkgs/by-name/ha/harfbuzz/package.nix                  | 10 ++++++----
 2 files changed, 17 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ha/harfbuzz/fix-disabled-vector-tests.patch

diff --git a/pkgs/by-name/ha/harfbuzz/fix-disabled-vector-tests.patch b/pkgs/by-name/ha/harfbuzz/fix-disabled-vector-tests.patch
new file mode 100644
index 000000000000..d66c07623419
--- /dev/null
+++ b/pkgs/by-name/ha/harfbuzz/fix-disabled-vector-tests.patch
@@ -0,0 +1,11 @@
+diff --git a/test/meson.build b/test/meson.build
+--- a/test/meson.build
++++ b/test/meson.build
+@@ -4,5 +4,7 @@ subdir('threads')
+ if not get_option('utilities').disabled()
+ subdir('subset')
+ subdir('shape')
++if not get_option('vector').disabled()
+ subdir('vector')
+ endif
++endif
diff --git a/pkgs/by-name/ha/harfbuzz/package.nix b/pkgs/by-name/ha/harfbuzz/package.nix
index c6d539f7517b..6cf181365a8e 100644
--- a/pkgs/by-name/ha/harfbuzz/package.nix
+++ b/pkgs/by-name/ha/harfbuzz/package.nix
@@ -36,20 +36,22 @@
   qt5,
   testers,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "harfbuzz${lib.optionalString withIcu "-icu"}";
-  version = "14.4.0";
+  version = "14.5.1";
 
   src = fetchurl {
     url = "https://github.com/harfbuzz/harfbuzz/releases/download/${finalAttrs.version}/harfbuzz-${finalAttrs.version}.tar.xz";
-    hash = "sha256-I1ftlmxs7Xv6cgsGQMAjEGWvARWPvqIVCT/6Fa7UQ3E=";
+    hash = "sha256-fi+k6MfJjo2BQGcfV3JUKvqqaszPvXRlBohrbYX3+NY=";
   };
 
   # This test fails reliably when executed through mesonCheckPhase but passes with
   # a direct 'meson test' checkPhase, the validated symbols are fine but msan is not happy
   # skipping this for now as it is not relevant for the packaging
-  patches = [ ./disable-check-symbols-test.patch ];
+  patches = [
+    ./disable-check-symbols-test.patch
+    ./fix-disabled-vector-tests.patch
+  ];
 
   postPatch = ''
     patchShebangs src/*.py test
