From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envoy: 1.35.2 -> 1.36.2
Date: Fri, 24 Oct 2025 18:55:45 +0000
Message-ID: <455332.patch.5a832364a0c0@nixpkgs.nixlore.dev>
In-Reply-To: <455332@nixpkgs.nixlore.dev>
References: <455332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455332/commits/5a832364a0c0ec18d52852ba6ace5060807edb4b
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../en/envoy/0002-nixpkgs-use-system-Go.patch |  4 ++--
 ...03-nixpkgs-use-system-C-C-toolchains.patch |  6 ++---
 ...04-nixpkgs-bump-rules_rust-to-0.60.0.patch |  6 ++---
 ...e-libevent-with-newer-CMake-policy-v.patch | 22 +++++++++++++++++++
 pkgs/by-name/en/envoy/package.nix             | 16 +++++++++-----
 5 files changed, 40 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/en/envoy/0005-nixpkgs-configure-libevent-with-newer-CMake-policy-v.patch

diff --git a/pkgs/by-name/en/envoy/0002-nixpkgs-use-system-Go.patch b/pkgs/by-name/en/envoy/0002-nixpkgs-use-system-Go.patch
index 7982cb746d9f..956fd37bf987 100644
--- a/pkgs/by-name/en/envoy/0002-nixpkgs-use-system-Go.patch
+++ b/pkgs/by-name/en/envoy/0002-nixpkgs-use-system-Go.patch
@@ -10,10 +10,10 @@ Signed-off-by: Luke Granger-Brown <git@lukegb.com>
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/bazel/dependency_imports.bzl b/bazel/dependency_imports.bzl
-index ecfe356b3f9c44dbc00877e57b72a675e9e5baf0..10be4b0b3f65e486c1dc8419337a5cf823431774 100644
+index d2ab0fc039089a208f1ab04910d56719a3568b9e..ce827807be8cae1833026aae632e01e91bfea40d 100644
 --- a/bazel/dependency_imports.bzl
 +++ b/bazel/dependency_imports.bzl
-@@ -24,7 +24,7 @@ load("@rules_rust//rust:defs.bzl", "rust_common")
+@@ -25,7 +25,7 @@ load("@rules_rust//rust:defs.bzl", "rust_common")
  load("@rules_rust//rust:repositories.bzl", "rules_rust_dependencies", "rust_register_toolchains", "rust_repository_set")
  
  # go version for rules_go
diff --git a/pkgs/by-name/en/envoy/0003-nixpkgs-use-system-C-C-toolchains.patch b/pkgs/by-name/en/envoy/0003-nixpkgs-use-system-C-C-toolchains.patch
index e8113b102ee7..d68b62eeb6ac 100644
--- a/pkgs/by-name/en/envoy/0003-nixpkgs-use-system-C-C-toolchains.patch
+++ b/pkgs/by-name/en/envoy/0003-nixpkgs-use-system-C-C-toolchains.patch
@@ -10,13 +10,13 @@ Signed-off-by: Luke Granger-Brown <git@lukegb.com>
  1 file changed, 5 insertions(+), 1 deletion(-)
 
 diff --git a/bazel/dependency_imports.bzl b/bazel/dependency_imports.bzl
-index 10be4b0b3f65e486c1dc8419337a5cf823431774..b0badb3ccab3b112043bd8616770f8014238d396 100644
+index ce827807be8cae1833026aae632e01e91bfea40d..cc8431aa48c45433b0477841b0707ed9fc02b81d 100644
 --- a/bazel/dependency_imports.bzl
 +++ b/bazel/dependency_imports.bzl
-@@ -38,7 +38,11 @@ def envoy_dependency_imports(
-         yq_version = YQ_VERSION,
+@@ -40,7 +40,11 @@ def envoy_dependency_imports(
          buf_sha = BUF_SHA,
          buf_version = BUF_VERSION):
+     compatibility_proxy_repo()
 -    rules_foreign_cc_dependencies()
 +    rules_foreign_cc_dependencies(
 +        register_default_tools=False,  # no prebuilt toolchains
diff --git a/pkgs/by-name/en/envoy/0004-nixpkgs-bump-rules_rust-to-0.60.0.patch b/pkgs/by-name/en/envoy/0004-nixpkgs-bump-rules_rust-to-0.60.0.patch
index b9aac1e2252f..1397ef1d581c 100644
--- a/pkgs/by-name/en/envoy/0004-nixpkgs-bump-rules_rust-to-0.60.0.patch
+++ b/pkgs/by-name/en/envoy/0004-nixpkgs-bump-rules_rust-to-0.60.0.patch
@@ -9,10 +9,10 @@ Signed-off-by: Luke Granger-Brown <git@lukegb.com>
  1 file changed, 3 insertions(+), 3 deletions(-)
 
 diff --git a/bazel/repository_locations.bzl b/bazel/repository_locations.bzl
-index 1293e432c815071ed55721760e583ac0e9f40108..664f8c8e2bf4641e7862e9321fd6f91d162c3c17 100644
+index d7fa4fa884d5af889c1d63a69b1ada0b6165b22d..871510e1e7cbe1c8cb340d5986ed59651bb4d5e9 100644
 --- a/bazel/repository_locations.bzl
 +++ b/bazel/repository_locations.bzl
-@@ -1528,8 +1528,8 @@ REPOSITORY_LOCATIONS_SPEC = dict(
+@@ -1564,8 +1564,8 @@ REPOSITORY_LOCATIONS_SPEC = dict(
          project_name = "Bazel rust rules",
          project_desc = "Bazel rust rules (used by Wasm)",
          project_url = "https://github.com/bazelbuild/rules_rust",
@@ -23,7 +23,7 @@ index 1293e432c815071ed55721760e583ac0e9f40108..664f8c8e2bf4641e7862e9321fd6f91d
          # Note: rules_rust should point to the releases, not archive to avoid the hassle of bootstrapping in crate_universe.
          # This is described in https://bazelbuild.github.io/rules_rust/crate_universe.html#setup, otherwise bootstrap
          # is required which in turn requires a system CC toolchains, not the bazel controlled ones.
-@@ -1540,7 +1540,7 @@ REPOSITORY_LOCATIONS_SPEC = dict(
+@@ -1576,7 +1576,7 @@ REPOSITORY_LOCATIONS_SPEC = dict(
              "dataplane_ext",
          ],
          extensions = ["envoy.wasm.runtime.wasmtime"],
diff --git a/pkgs/by-name/en/envoy/0005-nixpkgs-configure-libevent-with-newer-CMake-policy-v.patch b/pkgs/by-name/en/envoy/0005-nixpkgs-configure-libevent-with-newer-CMake-policy-v.patch
new file mode 100644
index 000000000000..daea5a359e55
--- /dev/null
+++ b/pkgs/by-name/en/envoy/0005-nixpkgs-configure-libevent-with-newer-CMake-policy-v.patch
@@ -0,0 +1,22 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Luke Granger-Brown <git@lukegb.com>
+Date: Fri, 24 Oct 2025 13:41:50 +0100
+Subject: [PATCH] nixpkgs: configure libevent with newer CMake policy version
+
+Signed-off-by: Luke Granger-Brown <git@lukegb.com>
+---
+ bazel/foreign_cc/BUILD | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/bazel/foreign_cc/BUILD b/bazel/foreign_cc/BUILD
+index dc07b536d38292c8f2c3cd4f92c3870210e702f5..584bf5229893eca38ba6abaa9b6f19271926df31 100644
+--- a/bazel/foreign_cc/BUILD
++++ b/bazel/foreign_cc/BUILD
+@@ -350,6 +350,7 @@ envoy_cmake(
+         "//conditions:default": ["-j1"],
+     }),
+     cache_entries = {
++        "CMAKE_POLICY_VERSION_MINIMUM": "3.5",
+         "EVENT__DISABLE_OPENSSL": "on",
+         "EVENT__DISABLE_MBEDTLS": "on",
+         "EVENT__DISABLE_REGRESS": "on",
diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
index 738f1b5fd606..01d8ff00c877 100644
--- a/pkgs/by-name/en/envoy/package.nix
+++ b/pkgs/by-name/en/envoy/package.nix
@@ -39,9 +39,9 @@ let
     # However, the version string is more useful for end-users.
     # These are contained in a attrset of their own to make it obvious that
     # people should update both.
-    version = "1.35.2";
-    rev = "2c2cd7efd119a5c9028b68a97d88a540248f8d18";
-    hash = "sha256-HhjIewZMOr9hzcnFPIckfK5PIozqdypSdmYgvb7ccds=";
+    version = "1.36.2";
+    rev = "dc2d3098ae5641555f15c71d5bb5ce0060a8015c";
+    hash = "sha256-ll7gn3y2dUW3kMtbUTjfi7ZTviE87S30ptiRlCPec9Q=";
   };
 
   # these need to be updated for any changes to fetchAttrs
@@ -50,13 +50,14 @@ let
       depsHash
     else
       {
-        x86_64-linux = "sha256-xBSSDxvp6VjZt+Fc62/eP5Z2WWfpkAGl1Z+PupyDpg4=";
-        aarch64-linux = "sha256-2g8x12zkyZyjkv5NubG4bVmiLiN8uoEZ33e6Azd1guw=";
+        x86_64-linux = "sha256-5PEtdV4uJPtXNDOW4xq07APr7IMgwCC7B/Bu3EU8Kx4=";
+        aarch64-linux = "sha256-CdPewwfgA3X6lZLY99tMbyVC4RI/UxLdwDekUyOqVaE=";
       }
       .${stdenv.system} or (throw "unsupported system ${stdenv.system}");
 
   python3 = python312;
   jdk = openjdk11_headless;
+  go = go_1_24;
 
 in
 buildBazelPackage rec {
@@ -84,6 +85,9 @@ buildBazelPackage rec {
 
       # bump rules_rust to support newer Rust
       ./0004-nixpkgs-bump-rules_rust-to-0.60.0.patch
+
+      # configure libevent with newer CMake policy version
+      ./0005-nixpkgs-configure-libevent-with-newer-CMake-policy-v.patch
     ];
     postPatch = ''
       chmod -R +w .
@@ -124,7 +128,7 @@ buildBazelPackage rec {
     cmake
     python3
     gn
-    go_1_24
+    go
     jdk
     ninja
     patchelf
