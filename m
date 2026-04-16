From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] scx: split C and Rust versions, Rust 1.0.20 -> 1.1.0, C 1.0.20 -> unstable
Date: Thu, 16 Apr 2026 08:18:47 +0000
Message-ID: <510525.patch.fa0e94d9d688@nixpkgs.nixlore.dev>
In-Reply-To: <510525@nixpkgs.nixlore.dev>
References: <510525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510525/commits/fa0e94d9d6887dae7d0deacecda32ba89672c981
X-GitHub-Login: aiwao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/scx/scx_cscheds.nix    | 17 ++++++++++++----
 pkgs/os-specific/linux/scx/scx_rustscheds.nix | 20 ++++++-------------
 2 files changed, 19 insertions(+), 18 deletions(-)

diff --git a/pkgs/os-specific/linux/scx/scx_cscheds.nix b/pkgs/os-specific/linux/scx/scx_cscheds.nix
index c9f419c59b3c..51f9431fbc27 100644
--- a/pkgs/os-specific/linux/scx/scx_cscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_cscheds.nix
@@ -1,4 +1,5 @@
 {
+  fetchFromGitHub,
   llvmPackages,
   libbpf,
   pkg-config,
@@ -12,7 +13,14 @@
 
 llvmPackages.stdenv.mkDerivation {
   pname = "scx_cscheds";
-  inherit (scx.rustscheds) version src;
+  version = "0-unstable-2026-01-13";
+
+  src = fetchFromGitHub {
+    owner = "sched-ext";
+    repo = "scx-c-examples";
+    rev = "82c692afe32ed4e79fd047a93d3ff316bf399287";
+    hash = "sha256-buXwId/4TwDfo/5mApMAEWHri92bW9x3jLEE5rawS3w=";
+  };
 
   postPatch = ''
     substituteInPlace ./scheds/c/Makefile \
@@ -47,10 +55,11 @@ llvmPackages.stdenv.mkDerivation {
   };
 
   meta = scx.rustscheds.meta // {
-    description = "Sched-ext C userspace schedulers";
+    description = "Sched-ext C example schedulers";
     longDescription = ''
-      This includes C based schedulers such as scx_central, scx_flatcg,
-      scx_nest, scx_pair, scx_qmap, scx_simple, scx_userland.
+      This includes C based example schedulers such as scx_central, scx_flatcg,
+      scx_nest, scx_pair, scx_qmap, scx_simple, scx_userland. These are examples,
+      and generally not recommended for end users.
 
       ::: {.note}
       Sched-ext schedulers are only available on kernels version 6.12 or later.
diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
index 565a760563b6..9814a2b02149 100644
--- a/pkgs/os-specific/linux/scx/scx_rustscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
@@ -14,16 +14,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "scx_rustscheds";
-  version = "1.0.20";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "sched-ext";
     repo = "scx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MUWbNsxmbCRCOWB2dHpi5dEY2rNRrINxJSyl5SNSO9Y=";
+    hash = "sha256-kPOAiy2siIKZ6/zz43qPW7bp27T98MOhwmZMxpVpito=";
   };
 
-  cargoHash = "sha256-H58wschck+l41fQh9W5SNVb5g9lAnw90SOSd/RtGXyw=";
+  cargoHash = "sha256-nXiprz5ryGJeTy9nnKaLSKE0FSl17YE88xFt9bUTTL8=";
 
   nativeBuildInputs = [
     pkg-config
@@ -51,17 +51,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "zerocallusedregs"
   ];
 
-  doCheck = true;
-  checkFlags = [
-    "--skip=compat::tests::test_ksym_exists"
-    "--skip=compat::tests::test_read_enum"
-    "--skip=compat::tests::test_struct_has_field"
-    "--skip=cpumask"
-    "--skip=topology"
-    "--skip=proc_data::tests::test_thread_operations"
-    "--skip=json::tests::test_with_resources"
-    "--skip=json::tests::test_with_dir"
-  ];
+  # most of the tests rely on system CPU topology info,
+  # which is not available in the sandbox
+  doCheck = false;
 
   passthru.tests.basic = nixosTests.scx;
   passthru.updateScript = nix-update-script { };
