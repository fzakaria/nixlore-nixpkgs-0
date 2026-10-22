From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.deltalake: 1.4.2 -> 1.6.6
Date: Thu, 22 Oct 2026 08:40:24 +0000
Message-ID: <577239.patch.60a52149df27@nixpkgs.nixlore.dev>
In-Reply-To: <577239@nixpkgs.nixlore.dev>
References: <577239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577239/commits/60a52149df27fcd44c48ed16f2736325121111ff
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/delta-io/delta-rs/blob/python-v1.6.6/CHANGELOG.md
---
 .../python-modules/deltalake/default.nix      | 106 ++++++++++++------
 1 file changed, 72 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/python-modules/deltalake/default.nix b/pkgs/development/python-modules/deltalake/default.nix
index 641f8e6676fe..0d5533027101 100644
--- a/pkgs/development/python-modules/deltalake/default.nix
+++ b/pkgs/development/python-modules/deltalake/default.nix
@@ -1,66 +1,95 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   rustPlatform,
-  arro3-core,
-  pyarrow,
+
+  # nativeBuildInputs
+  pkg-config,
+
+  # buildInputs
   openssl,
-  stdenv,
   libiconv,
+
+  # dependencies
+  arro3-core,
+  deprecated,
+
+  # optional-dependencies
+  pandas,
+  pyarrow,
+
+  # tests
+  arro3-io,
+  azure-storage-blob,
+  cacert,
   opentelemetry-api,
   opentelemetry-sdk,
-  pkg-config,
   polars,
-  pytestCheckHook,
   pytest-benchmark,
   pytest-cov-stub,
   pytest-mock,
   pytest-timeout,
-  pandas,
-  deprecated,
-  azure-storage-blob,
+  pytestCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "deltalake";
-  version = "1.4.2";
+  version = "1.6.6";
   pyproject = true;
+  __structuredAttrs = true;
 
+  # The GitHub repository does not ship a Cargo.lock
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-lX5SYk4dzuNfCSCGjj0Vof6rQPzQ/NRoIjGjPaPUQto=";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-kYZNl620KfqLh0i09o1pras9BBf/qfEAvbhYBYkMmX8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit src;
-    hash = "sha256-z7Qv/YGH2o5rQVeDs1m8fqJd6hgvGvf+TldUvAR7CGY=";
+    inherit (finalAttrs) src;
+    hash = "sha256-PELrTQyjD+Rqh+kco57WahmpW/qBykd/3MVbejHsozk=";
   };
 
-  env.OPENSSL_NO_VENDOR = 1;
-
-  dependencies = [
-    arro3-core
-    deprecated
-  ];
+  # maturin >= 1.13 skips adding `-undefined dynamic_lookup` on darwin as it finds it in
+  # python/.cargo/config.toml, which cargo never reads (it runs from the source root).
+  # https://github.com/NixOS/nixpkgs/issues/541257
+  postPatch = ''
+    rm -r python/.cargo
+  '';
 
-  buildInputs = [
-    openssl
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
-  ];
+  env = {
+    OPENSSL_NO_VENDOR = 1;
+    # Previously set in python/.cargo/config.toml
+    JEMALLOC_SYS_WITH_MALLOC_CONF = "dirty_decay_ms:500,muzzy_decay_ms:1000";
+  }
+  # Support 64K page kernels, as upstream does for its wheels
+  # https://github.com/delta-io/delta-rs/issues/4413
+  // lib.optionalAttrs (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) {
+    JEMALLOC_SYS_WITH_LG_PAGE = 16;
+  };
 
   nativeBuildInputs = [
     pkg-config # openssl-sys needs this
-    writableTmpDirAsHomeHook
   ]
   ++ (with rustPlatform; [
     cargoSetupHook
     maturinBuildHook
   ]);
 
+  buildInputs = [
+    openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libiconv
+  ];
+
+  dependencies = [
+    arro3-core
+    deprecated
+  ];
+
   optional-dependencies = {
     pandas = [ pandas ];
     pyarrow = [ pyarrow ];
@@ -69,30 +98,39 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "deltalake" ];
 
   nativeCheckInputs = [
+    arro3-io
     azure-storage-blob
+    # The OpenDAL backends need CA certificates to build their HTTP client
+    cacert
     opentelemetry-api
     opentelemetry-sdk
     polars
-    pytestCheckHook
     pytest-benchmark
     pytest-cov-stub
     pytest-mock
     pytest-timeout
+    pytestCheckHook
+    writableTmpDirAsHomeHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
+  disabledTests = [
+    # Flaky: compares a µs-precision start time with the ms-truncated file modificationTime
+    #   AssertionError: assert 1792660007.508148 < 1792660007.508
+    "test_nanosecond_timestamps_cast_to_microsecond_by_default"
+  ];
+
+  # For paths in tests to work, we have to be in the python directory.
+  # Also remove the source package so that tests use the built one.
   preCheck = ''
-    # For paths in test to work, we have to be in python dir
     cd python
-
-    # In tests we want to use deltalake that we have built
     rm -rf deltalake
   '';
 
   meta = {
     description = "Native Rust library for Delta Lake, with bindings into Python";
     homepage = "https://github.com/delta-io/delta-rs";
-    changelog = "https://github.com/delta-io/delta-rs/blob/python-v${version}/CHANGELOG.md";
+    changelog = "https://github.com/delta-io/delta-rs/blob/python-v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       kfollesdal
@@ -101,4 +139,4 @@ buildPythonPackage rec {
       andershus
     ];
   };
-}
+})
