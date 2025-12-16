From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] servo: Link against our ICU
Date: Tue, 16 Dec 2025 23:38:38 +0000
Message-ID: <471491.patch.d67e652b9636@nixpkgs.nixlore.dev>
In-Reply-To: <471491@nixpkgs.nixlore.dev>
References: <471491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471491/commits/d67e652b96366316ca1530a015279e15a3beac1b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../se/servo/mozjs-use-system-icu.patch       | 39 +++++++++++++++++++
 pkgs/by-name/se/servo/package.nix             | 33 +++++++++++-----
 .../se/servo/servo-use-system-icu.patch       | 16 ++++++++
 3 files changed, 78 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/se/servo/mozjs-use-system-icu.patch
 create mode 100644 pkgs/by-name/se/servo/servo-use-system-icu.patch

diff --git a/pkgs/by-name/se/servo/mozjs-use-system-icu.patch b/pkgs/by-name/se/servo/mozjs-use-system-icu.patch
new file mode 100644
index 000000000000..724359f27d10
--- /dev/null
+++ b/pkgs/by-name/se/servo/mozjs-use-system-icu.patch
@@ -0,0 +1,39 @@
+diff --git a/build.rs b/build.rs
+index 7e2904394..1e7186804 100644
+--- a/build.rs
++++ b/build.rs
+@@ -27,6 +27,7 @@ const ENV_VARS: &'static [&'static str] = &[
+     "MOZJS_CREATE_ARCHIVE",
+     "MOZJS_FORCE_RERUN",
+     "MOZJS_FROM_SOURCE",
++    "MOZJS_USE_SYSTEM_ICU",
+     "PYTHON",
+     "STLPORT_LIBS",
+ ];
+@@ -457,6 +458,11 @@ fn should_build_from_source() -> bool {
+             "Environment variable MOZJS_CREATE_ARCHIVE is set. Building from source directly."
+         );
+         true
++    } else if env::var_os("MOZJS_USE_SYSTEM_ICU").is_some() {
++        println!(
++            "Environment variable MOZJS_USE_SYSTEM_ICU is set. Building from source directly."
++        );
++        true
+     } else if env::var_os("MOZJS_ARCHIVE").is_some() {
+         false
+     } else if env::var_os("CARGO_FEATURE_DEBUGMOZJS").is_some() {
+diff --git a/makefile.cargo b/makefile.cargo
+index 4dd2c7ad6..ecfdb6a2c 100644
+--- a/makefile.cargo
++++ b/makefile.cargo
+@@ -45,6 +45,10 @@ ifneq (,$(CCACHE))
+ 	CONFIGURE_FLAGS += --with-ccache=$(CCACHE)
+ endif
+ 
++ifneq (,$(MOZJS_USE_SYSTEM_ICU))
++	CONFIGURE_FLAGS += --with-system-icu
++endif
++
+ 
+ ifneq (,$(MACOS_SDK_PATH))
+ 	CONFIGURE_FLAGS += --with-macos-sdk=$(MACOS_SDK_PATH)
diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index fd6b64e8ea70..263bb699b92c 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -28,6 +28,7 @@
   freetype,
   gst_all_1,
   harfbuzz,
+  icu77,
   libGL,
   libunwind,
   libxkbcommon,
@@ -83,6 +84,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-FR9/5aZ7e2ekYYCFQMr55JXuJScqjDKb4o+w6nNr4yo=";
 
+  patches = [
+    ./servo-use-system-icu.patch
+  ];
+
+  postPatch = ''
+    patch -p1 -d ../servo-*-vendor/mozjs_sys-*/ -i ${./mozjs-use-system-icu.patch}
+  '';
+
   # set `HOME` to a temp dir for write access
   # Fix invalid option errors during linking (https://github.com/mozilla/nixpkgs-mozilla/commit/c72ff151a3e25f14182569679ed4cd22ef352328)
   preConfigure = ''
@@ -121,6 +130,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gst_all_1.gst-plugins-bad
     gst_all_1.gst-plugins-ugly
     harfbuzz
+    icu77
     libunwind
     libGL
     zlib
@@ -138,16 +148,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "servo_allocator/use-system-allocator"
   ];
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    [
-      # mozjs-sys fails with:
-      #  cc1plus: error: '-Wformat-security' ignored without '-Wformat'
-      "-Wno-error=format-security"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "-I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1"
-    ]
-  );
+  env = {
+    NIX_CFLAGS_COMPILE = toString (
+      [
+        # mozjs-sys fails with:
+        #  cc1plus: error: '-Wformat-security' ignored without '-Wformat'
+        "-Wno-error=format-security"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        "-I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1"
+      ]
+    );
+    MOZJS_USE_SYSTEM_ICU = "1";
+  };
 
   # copy resources into `$out` to be used during runtime
   # link runtime libraries
diff --git a/pkgs/by-name/se/servo/servo-use-system-icu.patch b/pkgs/by-name/se/servo/servo-use-system-icu.patch
new file mode 100644
index 000000000000..ce93f153cef6
--- /dev/null
+++ b/pkgs/by-name/se/servo/servo-use-system-icu.patch
@@ -0,0 +1,16 @@
+diff --git a/ports/servoshell/build.rs b/ports/servoshell/build.rs
+index e59c002d30d..e90aad23aeb 100644
+--- a/ports/servoshell/build.rs
++++ b/ports/servoshell/build.rs
+@@ -74,6 +74,11 @@ fn main() -> Result<(), Box<dyn Error>> {
+         println!("cargo:rustc-link-search=native={}", out.display());
+     }
+ 
++    if std::env::var_os("MOZJS_USE_SYSTEM_ICU").is_some() {
++        println!("cargo:rustc-link-lib=icuuc");
++        println!("cargo:rustc-link-lib=icui18n");
++    }
++
+     match git_sha() {
+         Ok(hash) => println!("cargo:rustc-env=GIT_SHA={}", hash),
+         Err(error) => {
