From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb: 1.12.2 -> 1.13.2
Date: Sun, 08 Nov 2026 19:24:20 +0000
Message-ID: <585062.patch.1006bab34f6d@nixpkgs.nixlore.dev>
In-Reply-To: <585062@nixpkgs.nixlore.dev>
References: <585062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585062/commits/1006bab34f6d1f19f61bd8219ef6b47d5b2f4ae5
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/influxdb/fix-unsigned-char.patch | 13 -------------
 pkgs/by-name/in/influxdb/package.nix             | 16 ++++++----------
 2 files changed, 6 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/by-name/in/influxdb/fix-unsigned-char.patch

diff --git a/pkgs/by-name/in/influxdb/fix-unsigned-char.patch b/pkgs/by-name/in/influxdb/fix-unsigned-char.patch
deleted file mode 100644
index 173e5b30e5ee..000000000000
--- a/pkgs/by-name/in/influxdb/fix-unsigned-char.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/flux/src/cffi.rs b/flux/src/cffi.rs
-index ba18e3d5..0c1badf8 100644
---- a/flux/src/cffi.rs
-+++ b/flux/src/cffi.rs
-@@ -1149,7 +1149,7 @@ from(bucket: v.bucket)
-     fn parse_with_invalid_utf8() {
-         let cfname = CString::new("foo.flux").unwrap();
-         let cfname_ptr: *const c_char = cfname.as_ptr();
--        let v: Vec<c_char> = vec![-61, 0];
-+        let v: Vec<c_char> = vec![-61i8 as c_char, 0];
-         let csrc: *const c_char = &v[0];
-         // Safety: both pointers are valid
-         let pkg = unsafe { flux_parse(cfname_ptr, csrc) };
diff --git a/pkgs/by-name/in/influxdb/package.nix b/pkgs/by-name/in/influxdb/package.nix
index e7678a7c0628..e963c5b05230 100644
--- a/pkgs/by-name/in/influxdb/package.nix
+++ b/pkgs/by-name/in/influxdb/package.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  libflux_version = "0.196.1";
+  libflux_version = "0.200.0";
 
   # This is copied from influxdb2 with the required flux version
   flux = rustPlatform.buildRustPackage (finalAttrs: {
@@ -20,12 +20,8 @@ let
       owner = "influxdata";
       repo = "flux";
       tag = "v${libflux_version}";
-      hash = "sha256-935aN2SxfNZvpG90rXuqZ2OTpSGLgiBDbZsBoG0WUvU=";
+      hash = "sha256-naQKGSYt+zI8N8ydFo0PBNUFnlkieW0Drz/VVeHlL0Q=";
     };
-    patches = [
-      # https://github.com/influxdata/flux/pull/5542
-      ./fix-unsigned-char.patch
-    ];
 
     # the `strict` feature, which is enabled by default, makes warnings fatal.
     # this often causes build failures when new compiler versions are released.
@@ -33,7 +29,7 @@ let
     buildFeatures = [ "cffi" ];
     sourceRoot = "${finalAttrs.src.name}/libflux";
 
-    cargoHash = "sha256-A6j/lb47Ob+Po8r1yvqBXDVP0Hf7cNz8WFZqiVUJj+Y=";
+    cargoHash = "sha256-E5A8PMblOIvZBWKcA+LkRmlSp8JR0pZy0bYMj7hftTg=";
     nativeBuildInputs = [ rustPlatform.bindgenHook ];
     buildInputs = lib.optional stdenv.hostPlatform.isDarwin libiconv;
     pkgcfg = ''
@@ -59,16 +55,16 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "influxdb";
-  version = "1.12.2";
+  version = "1.13.2";
 
   src = fetchFromGitHub {
     owner = "influxdata";
     repo = "influxdb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q05mKmAXxrk7IVNxUD8HHNKnWCxmNCdsr6NK7d7vOHM=";
+    hash = "sha256-RphVmI1bS5QSA+pgPanjoCS1/VpGJG1MpsPq1eh9Bb4=";
   };
 
-  vendorHash = "sha256-+6fOq/2YVz74Loy1pVLVRTr4OQm/fEBNtHy3+FQn51A=";
+  vendorHash = "sha256-a+yrF1dqMZAqRNq1Moj+zz9kIMPIHr2i4pgWnsbmwMw=";
 
   nativeBuildInputs = [ pkg-config ];
 
