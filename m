From: "Colton J. McCurdy" <mccurdyc22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] progress: rust issues now - rust_nix_x86_64_impl
Date: Mon, 14 Jul 2025 11:45:50 +0000
Message-ID: <425071.patch.5ecf8fe5f285@nixpkgs.nixlore.dev>
In-Reply-To: <425071@nixpkgs.nixlore.dev>
References: <425071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425071/commits/5ecf8fe5f285e0ac832d9e2e8431d5d60dccc2cd
X-GitHub-Login: mccurdyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Colton J. McCurdy <mccurdyc22@gmail.com>
---
 .../0005-com_github_wasmtime_from_nix.patch   | 28 +++++++++++++
 .../0006-proxy_wasm_cpp_host_from_nix.patch   | 26 +++++++++++++
 pkgs/by-name/en/envoy/package.nix             | 39 +++++++++++++++++++
 3 files changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/en/envoy/0005-com_github_wasmtime_from_nix.patch
 create mode 100644 pkgs/by-name/en/envoy/0006-proxy_wasm_cpp_host_from_nix.patch

diff --git a/pkgs/by-name/en/envoy/0005-com_github_wasmtime_from_nix.patch b/pkgs/by-name/en/envoy/0005-com_github_wasmtime_from_nix.patch
new file mode 100644
index 000000000000..fc807283fdb2
--- /dev/null
+++ b/pkgs/by-name/en/envoy/0005-com_github_wasmtime_from_nix.patch
@@ -0,0 +1,28 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: "Colton J. McCurdy" <mccurdyc22@gmail.com>
+Date: Sun, 6 Jul 2025 20:21:53 -0400
+Subject: [PATCH] com_github_wasmtime_from_nix
+
+Signed-off-by: Colton J. McCurdy <mccurdyc22@gmail.com>
+---
+ WORKSPACE | 8 ++++++++
+ 1 file changed, 8 insertions(+)
+
+diff --git a/WORKSPACE b/WORKSPACE
+index e4460bfc547561a9dfe1f2e2f3a39b01c992a3c2..32d880446dc76c635f17e3eed0b5a681cd1cc035 100644
+--- a/WORKSPACE
++++ b/WORKSPACE
+@@ -1,5 +1,13 @@
+ workspace(name = "envoy")
+ 
++# com_github_wasmtime matches the name in repository_locations to essentially override it.
++new_local_repository(
++    name = "com_github_wasmtime",
++    path = "@com_github_wasmtime_from_nix@",
++
++    build_file = "@proxy_wasm_cpp_host//:bazel/external/wasmtime.BUILD",
++)
++
+ load("//bazel:api_binding.bzl", "envoy_api_binding")
+ 
+ envoy_api_binding()
diff --git a/pkgs/by-name/en/envoy/0006-proxy_wasm_cpp_host_from_nix.patch b/pkgs/by-name/en/envoy/0006-proxy_wasm_cpp_host_from_nix.patch
new file mode 100644
index 000000000000..a17ac5704ee2
--- /dev/null
+++ b/pkgs/by-name/en/envoy/0006-proxy_wasm_cpp_host_from_nix.patch
@@ -0,0 +1,26 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: "Colton J. McCurdy" <mccurdyc22@gmail.com>
+Date: Fri, 4 Jul 2025 15:55:54 -0400
+Subject: [PATCH] proxy_wasm_cpp_host_from_nix
+
+Signed-off-by: Colton J. McCurdy <mccurdyc22@gmail.com>
+---
+ WORKSPACE | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/WORKSPACE b/WORKSPACE
+index e4460bfc547561a9dfe1f2e2f3a39b01c992a3c2..8cb19fef07fdcb86ab716f11fe3048bb42fa4f83 100644
+--- a/WORKSPACE
++++ b/WORKSPACE
+@@ -1,5 +1,11 @@
+ workspace(name = "envoy")
+ 
++# matches the name in bazel/repository_locations.bzl to essentially override it.
++local_repository(
++    name = "proxy_wasm_cpp_host",
++    path = "@proxy_wasm_cpp_host_from_nix@",
++)
++
+ load("//bazel:api_binding.bzl", "envoy_api_binding")
+ 
+ envoy_api_binding()
diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
index 505ee744c3d3..98270ebca83d 100644
--- a/pkgs/by-name/en/envoy/package.nix
+++ b/pkgs/by-name/en/envoy/package.nix
@@ -11,9 +11,11 @@
   rustc,
   rustPlatform,
   cmake,
+  git,
   gn,
   go,
   jdk,
+  neovim,
   ninja,
   patchelf,
   python3,
@@ -23,6 +25,7 @@
   gnutar,
   gnugrep,
   envoy,
+  breakpointHook,
 
   # v8 (upstream default), wavm, wamr, wasmtime, disabled
   wasmRuntime ? "wamr",
@@ -39,6 +42,29 @@ let
     hash = "sha256-f9JsgHEyOg1ZoEb7d3gy3+qoovpA3oOx6O8yL0U8mhI=";
   };
 
+  # https://github.com/envoyproxy/envoy/blob/e439c73e32dfefff0baa4adedfb268c8742a7617/bazel/repository_locations.bzl#L1161-L1175
+  # https://github.com/hsjobeki/nixpkgs/blob/43bceee4fd57058437d9ec90eae7c1b280509653/pkgs/build-support/fetchgithub/default.nix#L4
+  com_github_wasmtime = fetchFromGitHub {
+    owner = "bytecodealliance";
+    repo = "wasmtime";
+    # matches version in upstream envoy
+    # https://github.com/mccurdyc/envoy/blob/6371b185dee99cd267e61ada6191e97f2406e334/bazel/repository_locations.bzl#L1165
+    # 24.0.2 - https://github.com/bytecodealliance/wasmtime/releases/tag/v24.0.2
+    rev = "c29a9bb9e23b48a95b0a03f3b90f885ab1252a93";
+    sha256 = "sha256-pqPyy1evR+qW0fEwIY4EnPDPwB4bKrym3raSs6jezP4=";
+  };
+
+  proxy_wasm_cpp_host = fetchFromGitHub {
+    owner = "proxy-wasm";
+    repo = "proxy-wasm-cpp-host";
+    # matches version in upstream envoy
+    # https://github.com/mccurdyc/envoy/blob/6371b185dee99cd267e61ada6191e97f2406e334/bazel/repository_locations.bzl#L1407
+    rev = "c4d7bb0fda912e24c64daf2aa749ec54cec99412";
+    # sha256 = pkgs.lib.fakeSha256;
+    sha256 = "sha256-NSowlubJ3OK4h2W9dqmzhkgpceaXZ7ore2cRkNlBm5Q=";
+    # Do we need to somehow also tell envoy that this is used for extensions or is this only doing the override of fetching the source?
+  };
+
   # these need to be updated for any changes to fetchAttrs
   depsHash =
     {
@@ -73,6 +99,11 @@ buildBazelPackage rec {
 
       # bump rules_rust to support newer Rust
       ./0004-nixpkgs-bump-rules_rust-to-0.60.0.patch
+
+      # https://github.com/mccurdyc/envoy/blob/6371b185dee99cd267e61ada6191e97f2406e334/api/bazel/envoy_http_archive.bzl#L4-L9
+      # Envoy's Bazel WONT fetch repos that are listed in the existing_rules list
+      ./0005-com_github_wasmtime_from_nix.patch
+      ./0006-proxy_wasm_cpp_host_from_nix.patch
     ];
     postPatch = ''
       chmod -R +w .
@@ -86,6 +117,10 @@ buildBazelPackage rec {
     sed -i '/javabase=/d' .bazelrc
     sed -i '/"-Werror"/d' bazel/envoy_internal.bzl
 
+    # https://nixos.org/manual/nixpkgs/unstable/#fun-substitute
+    substituteInPlace WORKSPACE --subst-var-by com_github_wasmtime_from_nix ${com_github_wasmtime}
+    substituteInPlace WORKSPACE --subst-var-by proxy_wasm_cpp_host_from_nix ${proxy_wasm_cpp_host}
+
     mkdir -p bazel/nix/
     substitute ${./bazel_nix.BUILD.bazel} bazel/nix/BUILD.bazel \
       --subst-var-by bash "$(type -p bash)"
@@ -114,10 +149,14 @@ buildBazelPackage rec {
     python3
     gn
     go
+    git
     jdk
     ninja
     patchelf
     cacert
+    # debugging
+    neovim
+    breakpointHook
   ];
 
   buildInputs = [ linuxHeaders ];
