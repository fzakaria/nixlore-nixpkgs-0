From: "Davis Schirmer" <git@djds.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ceph: Build with Python 3.12
Date: Sun, 26 Oct 2025 14:46:16 +0000
Message-ID: <455889.patch.1df388bbd7f9@nixpkgs.nixlore.dev>
In-Reply-To: <455889@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889/commits/1df388bbd7f9c44474bb9220f3a46eb5d6bda2a7
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also patch s3select for arrow-cpp 20.

See: https://github.com/NixOS/nixpkgs/pull/426609

Also:

* Build with current `fmt`

Split (from the original larger contribution
https://github.com/NixOS/nixpkgs/pull/443671
) done by:
Niklas Hambüchen <mail@nh2.me>
---
 pkgs/by-name/ce/ceph/arrow-cpp-19.nix         | 346 ------------------
 .../cryptography-vectors.nix                  |  36 --
 .../ceph/old-python-packages/cryptography.nix | 140 -------
 ...or-CVE-2023-49083-on-cryptography-40.patch |  44 ---
 .../ce/ceph/old-python-packages/trustme.nix   |  52 ---
 pkgs/by-name/ce/ceph/package.nix              | 202 +++-------
 pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix  | 138 +++++++
 .../patches/fix-findliburing.patch            |  29 ++
 8 files changed, 224 insertions(+), 763 deletions(-)
 delete mode 100644 pkgs/by-name/ce/ceph/arrow-cpp-19.nix
 delete mode 100644 pkgs/by-name/ce/ceph/old-python-packages/cryptography-vectors.nix
 delete mode 100644 pkgs/by-name/ce/ceph/old-python-packages/cryptography.nix
 delete mode 100644 pkgs/by-name/ce/ceph/old-python-packages/python-cryptography-Cherry-pick-fix-for-CVE-2023-49083-on-cryptography-40.patch
 delete mode 100644 pkgs/by-name/ce/ceph/old-python-packages/trustme.nix
 create mode 100644 pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix
 create mode 100644 pkgs/by-name/ce/ceph/rocksdb_7_9/patches/fix-findliburing.patch

diff --git a/pkgs/by-name/ce/ceph/arrow-cpp-19.nix b/pkgs/by-name/ce/ceph/arrow-cpp-19.nix
deleted file mode 100644
index eb2d7ecc628c..000000000000
--- a/pkgs/by-name/ce/ceph/arrow-cpp-19.nix
+++ /dev/null
@@ -1,346 +0,0 @@
-# This is is arrow-cpp < 20 used as a workaround for
-# Ceph not supporting >= yet, taken from nixpkgs commit
-#     97ae53798f6a7c7c3c259ad8c2cbcede6ca34b2a~
-# This should be entirely removed when upstream bug
-#     https://tracker.ceph.com/issues/71269
-# is fixed.
-{
-  stdenv,
-  lib,
-  fetchurl,
-  fetchpatch2,
-  fetchFromGitHub,
-  fixDarwinDylibNames,
-  autoconf,
-  aws-sdk-cpp,
-  aws-sdk-cpp-arrow ? aws-sdk-cpp.override {
-    apis = [
-      "cognito-identity"
-      "config"
-      "identity-management"
-      "s3"
-      "sts"
-      "transfer"
-    ];
-  },
-  boost,
-  brotli,
-  bzip2,
-  cmake,
-  crc32c,
-  curl,
-  flatbuffers,
-  gflags,
-  glog,
-  google-cloud-cpp,
-  grpc,
-  gtest,
-  libbacktrace,
-  lz4,
-  minio,
-  ninja,
-  nlohmann_json,
-  openssl,
-  perl,
-  pkg-config,
-  protobuf,
-  python3,
-  rapidjson,
-  re2,
-  snappy,
-  sqlite,
-  thrift,
-  tzdata,
-  utf8proc,
-  which,
-  zlib,
-  zstd,
-  testers,
-  enableShared ? !stdenv.hostPlatform.isStatic,
-  enableFlight ? stdenv.buildPlatform == stdenv.hostPlatform,
-  # Disable also on RiscV
-  # configure: error: cannot determine number of significant virtual address bits
-  enableJemalloc ?
-    !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isAarch64 && !stdenv.hostPlatform.isRiscV64,
-  enableS3 ? true,
-  # google-cloud-cpp fails to build on RiscV
-  enableGcs ? !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isRiscV64,
-}:
-
-let
-  arrow-testing = fetchFromGitHub {
-    name = "arrow-testing";
-    owner = "apache";
-    repo = "arrow-testing";
-    rev = "4d209492d514c2d3cb2d392681b9aa00e6d8da1c";
-    hash = "sha256-IkiCbuy0bWyClPZ4ZEdkEP7jFYLhM7RCuNLd6Lazd4o=";
-  };
-
-  parquet-testing = fetchFromGitHub {
-    name = "parquet-testing";
-    owner = "apache";
-    repo = "parquet-testing";
-    rev = "c7cf1374cf284c0c73024cd1437becea75558bf8";
-    hash = "sha256-DThjyZ34LajHwXZy1IhYKUGUG/ejQ9WvBNuI8eUKmSs=";
-  };
-
-  version = "19.0.1";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "arrow-cpp";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "apache";
-    repo = "arrow";
-    rev = "apache-arrow-${version}";
-    hash = "sha256-toHwUIOZRpgR0K7pQtT5nqWpO9G7AuHYTcvA6UVg9lA=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/cpp";
-
-  patches = [
-    (fetchpatch2 {
-      name = "protobuf-30-compat.patch";
-      url = "https://github.com/apache/arrow/pull/46136.patch";
-      hash = "sha256-WTpe/eT3himlCHN/R78w1sF0HG859mE2ZN70U+9N8Ag=";
-      stripLen = 1;
-    })
-    (fetchpatch2 {
-      name = "cmake-fix.patch";
-      url = "https://github.com/apache/arrow/commit/48c0bbbd4a2eedcca518caeb7f7547c7988dc740.patch?full_index=1";
-      hash = "sha256-i/vZy/61VYP+mo1AxfoiBSjTip04vhFOh3hGjHCJy6g=";
-      stripLen = 1; # applying patch from within `cpp/` subdirectory
-    })
-  ];
-
-  # versions are all taken from
-  # https://github.com/apache/arrow/blob/apache-arrow-${version}/cpp/thirdparty/versions.txt
-
-  # jemalloc: arrow uses a custom prefix to prevent default allocator symbol
-  # collisions as well as custom build flags
-  ${if enableJemalloc then "ARROW_JEMALLOC_URL" else null} = fetchurl {
-    url = "https://github.com/jemalloc/jemalloc/releases/download/5.3.0/jemalloc-5.3.0.tar.bz2";
-    hash = "sha256-LbgtHnEZ3z5xt2QCGbbf6EeJvAU3mDw7esT3GJrs/qo=";
-  };
-
-  # mimalloc: arrow uses custom build flags for mimalloc
-  ARROW_MIMALLOC_URL = fetchFromGitHub {
-    owner = "microsoft";
-    repo = "mimalloc";
-    rev = "v2.0.6";
-    hash = "sha256-u2ITXABBN/dwU+mCIbL3tN1f4c17aBuSdNTV+Adtohc=";
-  };
-
-  ARROW_XSIMD_URL = fetchFromGitHub {
-    owner = "xtensor-stack";
-    repo = "xsimd";
-    rev = "13.0.0";
-    hash = "sha256-qElJYW5QDj3s59L3NgZj5zkhnUMzIP2mBa1sPks3/CE=";
-  };
-
-  ARROW_SUBSTRAIT_URL = fetchFromGitHub {
-    owner = "substrait-io";
-    repo = "substrait";
-    rev = "v0.44.0";
-    hash = "sha256-V739IFTGPtbGPlxcOi8sAaYSDhNUEpITvN9IqdPReug=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    ninja
-    autoconf # for vendored jemalloc
-    flatbuffers
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
-  buildInputs = [
-    boost
-    brotli
-    bzip2
-    flatbuffers
-    gflags
-    glog
-    gtest
-    libbacktrace
-    lz4
-    nlohmann_json # alternative JSON parser to rapidjson
-    protobuf # substrait requires protobuf
-    rapidjson
-    re2
-    snappy
-    thrift
-    utf8proc
-    zlib
-    zstd
-  ]
-  ++ lib.optionals enableFlight [
-    grpc
-    openssl
-    protobuf
-    sqlite
-  ]
-  ++ lib.optionals enableS3 [
-    aws-sdk-cpp-arrow
-    openssl
-  ]
-  ++ lib.optionals enableGcs [
-    crc32c
-    curl
-    google-cloud-cpp
-    grpc
-    nlohmann_json
-  ];
-
-  preConfigure = ''
-    patchShebangs build-support/
-    substituteInPlace "src/arrow/vendored/datetime/tz.cpp" \
-      --replace-fail 'discover_tz_dir();' '"${tzdata}/share/zoneinfo";'
-  '';
-
-  cmakeFlags = [
-    "-DCMAKE_FIND_PACKAGE_PREFER_CONFIG=ON"
-    "-DARROW_BUILD_SHARED=${if enableShared then "ON" else "OFF"}"
-    "-DARROW_BUILD_STATIC=${if enableShared then "OFF" else "ON"}"
-    "-DARROW_BUILD_TESTS=${if enableShared then "ON" else "OFF"}"
-    "-DARROW_BUILD_INTEGRATION=ON"
-    "-DARROW_BUILD_UTILITIES=ON"
-    "-DARROW_EXTRA_ERROR_CONTEXT=ON"
-    "-DARROW_VERBOSE_THIRDPARTY_BUILD=ON"
-    "-DARROW_DEPENDENCY_SOURCE=SYSTEM"
-    "-Dxsimd_SOURCE=AUTO"
-    "-DARROW_DEPENDENCY_USE_SHARED=${if enableShared then "ON" else "OFF"}"
-    "-DARROW_COMPUTE=ON"
-    "-DARROW_CSV=ON"
-    "-DARROW_DATASET=ON"
-    "-DARROW_FILESYSTEM=ON"
-    "-DARROW_FLIGHT_SQL=${if enableFlight then "ON" else "OFF"}"
-    "-DARROW_HDFS=ON"
-    "-DARROW_IPC=ON"
-    "-DARROW_JEMALLOC=${if enableJemalloc then "ON" else "OFF"}"
-    "-DARROW_JSON=ON"
-    "-DARROW_USE_GLOG=ON"
-    "-DARROW_WITH_BACKTRACE=ON"
-    "-DARROW_WITH_BROTLI=ON"
-    "-DARROW_WITH_BZ2=ON"
-    "-DARROW_WITH_LZ4=ON"
-    "-DARROW_WITH_NLOHMANN_JSON=ON"
-    "-DARROW_WITH_SNAPPY=ON"
-    "-DARROW_WITH_UTF8PROC=ON"
-    "-DARROW_WITH_ZLIB=ON"
-    "-DARROW_WITH_ZSTD=ON"
-    "-DARROW_MIMALLOC=ON"
-    "-DARROW_SUBSTRAIT=ON"
-    "-DARROW_FLIGHT=${if enableFlight then "ON" else "OFF"}"
-    "-DARROW_FLIGHT_TESTING=${if enableFlight then "ON" else "OFF"}"
-    "-DARROW_S3=${if enableS3 then "ON" else "OFF"}"
-    "-DARROW_GCS=${if enableGcs then "ON" else "OFF"}"
-    # Parquet options:
-    "-DARROW_PARQUET=ON"
-    "-DPARQUET_BUILD_EXECUTABLES=ON"
-    "-DPARQUET_REQUIRE_ENCRYPTION=ON"
-  ]
-  ++ lib.optionals (!enableShared) [ "-DARROW_TEST_LINKAGE=static" ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DCMAKE_INSTALL_RPATH=@loader_path/../lib" # needed for tools executables
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isx86_64) [ "-DARROW_USE_SIMD=OFF" ]
-  ++ lib.optionals enableS3 [
-    "-DAWSSDK_CORE_HEADER_FILE=${aws-sdk-cpp-arrow}/include/aws/core/Aws.h"
-  ];
-
-  doInstallCheck = true;
-  ARROW_TEST_DATA = lib.optionalString finalAttrs.doInstallCheck "${arrow-testing}/data";
-  PARQUET_TEST_DATA = lib.optionalString finalAttrs.doInstallCheck "${parquet-testing}/data";
-  GTEST_FILTER =
-    let
-      # Upstream Issue: https://issues.apache.org/jira/browse/ARROW-11398
-      filteredTests =
-        lib.optionals stdenv.hostPlatform.isAarch64 [
-          "TestFilterKernelWithNumeric/3.CompareArrayAndFilterRandomNumeric"
-          "TestFilterKernelWithNumeric/7.CompareArrayAndFilterRandomNumeric"
-          "TestCompareKernel.PrimitiveRandomTests"
-        ]
-        ++ lib.optionals enableS3 [
-          "S3OptionsTest.FromUri"
-          "S3RegionResolutionTest.NonExistentBucket"
-          "S3RegionResolutionTest.PublicBucket"
-          "S3RegionResolutionTest.RestrictedBucket"
-          "TestMinioServer.Connect"
-          "TestS3FS.*"
-          "TestS3FSGeneric.*"
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isDarwin [
-          # TODO: revisit at 12.0.0 or when
-          # https://github.com/apache/arrow/commit/295c6644ca6b67c95a662410b2c7faea0920c989
-          # is available, see
-          # https://github.com/apache/arrow/pull/15288#discussion_r1071244661
-          "ExecPlanExecution.StressSourceSinkStopped"
-        ];
-    in
-    lib.optionalString finalAttrs.doInstallCheck "-${lib.concatStringsSep ":" filteredTests}";
-
-  __darwinAllowLocalNetworking = true;
-
-  nativeInstallCheckInputs = [
-    perl
-    which
-    sqlite
-  ]
-  ++ lib.optionals enableS3 [ minio ]
-  ++ lib.optionals enableFlight [ python3 ];
-
-  installCheckPhase =
-    let
-      disabledTests = [
-        # flaky
-        "arrow-flight-test"
-        # requires networking
-        "arrow-gcsfs-test"
-        "arrow-flight-integration-test"
-      ];
-    in
-    ''
-      runHook preInstallCheck
-
-      ctest -L unittest --exclude-regex '^(${lib.concatStringsSep "|" disabledTests})$'
-
-      runHook postInstallCheck
-    '';
-
-  meta = with lib; {
-    description = "Cross-language development platform for in-memory data";
-    homepage = "https://arrow.apache.org/docs/cpp/";
-    license = licenses.asl20;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      tobim
-      veprbl
-      cpcloud
-    ];
-    pkgConfigModules = [
-      "arrow"
-      "arrow-acero"
-      "arrow-compute"
-      "arrow-csv"
-      "arrow-dataset"
-      "arrow-filesystem"
-      "arrow-flight"
-      "arrow-flight-sql"
-      "arrow-flight-testing"
-      "arrow-json"
-      "arrow-substrait"
-      "arrow-testing"
-      "parquet"
-    ];
-  };
-  passthru = {
-    inherit
-      enableFlight
-      enableJemalloc
-      enableS3
-      enableGcs
-      ;
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-  };
-})
diff --git a/pkgs/by-name/ce/ceph/old-python-packages/cryptography-vectors.nix b/pkgs/by-name/ce/ceph/old-python-packages/cryptography-vectors.nix
deleted file mode 100644
index 74fd8dd95676..000000000000
--- a/pkgs/by-name/ce/ceph/old-python-packages/cryptography-vectors.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-# This older version only exists because `ceph` needs it, see `cryptography.nix`.
-{
-  buildPythonPackage,
-  fetchPypi,
-  lib,
-  cryptography,
-}:
-
-buildPythonPackage rec {
-  pname = "cryptography-vectors";
-  # The test vectors must have the same version as the cryptography package
-  inherit (cryptography) version;
-  format = "setuptools";
-
-  src = fetchPypi {
-    pname = "cryptography_vectors";
-    inherit version;
-    hash = "sha256-hGBwa1tdDOSoVXHKM4nPiPcAu2oMYTPcn+D1ovW9oEE=";
-  };
-
-  # No tests included
-  doCheck = false;
-
-  pythonImportsCheck = [ "cryptography_vectors" ];
-
-  meta = with lib; {
-    description = "Test vectors for the cryptography package";
-    homepage = "https://cryptography.io/en/latest/development/test-vectors/";
-    # Source: https://github.com/pyca/cryptography/tree/master/vectors;
-    license = with licenses; [
-      asl20
-      bsd3
-    ];
-    maintainers = with maintainers; [ nh2 ];
-  };
-}
diff --git a/pkgs/by-name/ce/ceph/old-python-packages/cryptography.nix b/pkgs/by-name/ce/ceph/old-python-packages/cryptography.nix
deleted file mode 100644
index f10d285617a7..000000000000
--- a/pkgs/by-name/ce/ceph/old-python-packages/cryptography.nix
+++ /dev/null
@@ -1,140 +0,0 @@
-# This older version only exists because `ceph` needs it, see its package.
-{
-  lib,
-  stdenv,
-  callPackage,
-  buildPythonPackage,
-  fetchPypi,
-  fetchpatch,
-  rustPlatform,
-  cargo,
-  rustc,
-  setuptoolsRustBuildHook,
-  openssl,
-  Security ? null,
-  isPyPy,
-  cffi,
-  pkg-config,
-  pytestCheckHook,
-  pytest-subtests,
-  pythonOlder,
-  pretend,
-  libiconv,
-  libxcrypt,
-  iso8601,
-  py,
-  pytz,
-  hypothesis,
-}:
-
-let
-  cryptography-vectors = callPackage ./cryptography-vectors.nix { };
-in
-buildPythonPackage rec {
-  pname = "cryptography";
-  version = "40.0.1"; # Also update the hash in vectors.nix
-  format = "setuptools";
-  disabled = pythonOlder "3.6";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-KAPy+LHpX2FEGZJsfm9V2CivxhTKXtYVQ4d65mjMNHI=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit
-      pname
-      version
-      src
-      cargoRoot
-      ;
-    hash = "sha256-pZHu3Oo9DWRAtldU0UvrH1FIg0bEvyfizPUhj9IBL58=";
-  };
-
-  # Since Cryptography v40 is quite outdated, we need to backport
-  # security fixes that are only available in newer versions.
-  patches = [
-    # Fix https://nvd.nist.gov/vuln/detail/CVE-2023-49083 which has no upstream backport.
-    # See https://github.com/pyca/cryptography/commit/f09c261ca10a31fe41b1262306db7f8f1da0e48a#diff-f5134bf8f3cf0a5cc8601df55e50697acc866c603a38caff98802bd8e17976c5R1893
-    ./python-cryptography-Cherry-pick-fix-for-CVE-2023-49083-on-cryptography-40.patch
-
-    # Fix https://nvd.nist.gov/vuln/detail/CVE-2024-26130
-    # See https://github.com/pyca/cryptography/commit/97d231672763cdb5959a3b191e692a362f1b9e55
-    (fetchpatch {
-      name = "python-cryptography-CVE-2024-26130-dont-crash-when-a-PKCS-12-key-and-cert-dont-match-mmap-mode.patch";
-      url = "https://github.com/pyca/cryptography/commit/97d231672763cdb5959a3b191e692a362f1b9e55.patch";
-      hash = "sha256-l45NOzOWhHW4nY4OIRpdjYQRvUW8BROGWdpkAtvVn0Y=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "--benchmark-disable" ""
-  '';
-
-  cargoRoot = "src/rust";
-
-  nativeBuildInputs = [
-    rustPlatform.cargoSetupHook
-    setuptoolsRustBuildHook
-    cargo
-    rustc
-    pkg-config
-  ]
-  ++ lib.optionals (!isPyPy) [ cffi ];
-
-  buildInputs = [
-    openssl
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
-  ]
-  ++ lib.optionals (pythonOlder "3.9") [ libxcrypt ];
-
-  propagatedBuildInputs = lib.optionals (!isPyPy) [ cffi ];
-
-  nativeCheckInputs = [
-    cryptography-vectors
-    hypothesis
-    iso8601
-    pretend
-    py
-    pytestCheckHook
-    pytest-subtests
-    pytz
-  ];
-
-  pytestFlags = [ "--disable-pytest-warnings" ];
-
-  disabledTestPaths = [
-    # save compute time by not running benchmarks
-    "tests/bench"
-    # aarch64-darwin forbids W+X memory, but this tests depends on it:
-    # * https://cffi.readthedocs.io/en/latest/using.html#callbacks
-    # furthermore, this test fails with OpenSSL 3.6.0, probably due to:
-    # * https://github.com/openssl/openssl/issues/28757
-    # * https://github.com/openssl/openssl/issues/28770
-    # * https://github.com/openssl/openssl/issues/28888
-    "tests/hazmat/backends/test_openssl_memleak.py"
-  ];
-
-  meta = with lib; {
-    description = "Package which provides cryptographic recipes and primitives";
-    longDescription = ''
-      Cryptography includes both high level recipes and low level interfaces to
-      common cryptographic algorithms such as symmetric ciphers, message
-      digests, and key derivation functions.
-      Our goal is for it to be your "cryptographic standard library". It
-      supports Python 2.7, Python 3.5+, and PyPy 5.4+.
-    '';
-    homepage = "https://github.com/pyca/cryptography";
-    changelog =
-      "https://cryptography.io/en/latest/changelog/#v" + replaceStrings [ "." ] [ "-" ] version;
-    license = with licenses; [
-      asl20
-      bsd3
-      psfl
-    ];
-    maintainers = with maintainers; [ nh2 ];
-  };
-}
diff --git a/pkgs/by-name/ce/ceph/old-python-packages/python-cryptography-Cherry-pick-fix-for-CVE-2023-49083-on-cryptography-40.patch b/pkgs/by-name/ce/ceph/old-python-packages/python-cryptography-Cherry-pick-fix-for-CVE-2023-49083-on-cryptography-40.patch
deleted file mode 100644
index 7ca05cf7450f..000000000000
--- a/pkgs/by-name/ce/ceph/old-python-packages/python-cryptography-Cherry-pick-fix-for-CVE-2023-49083-on-cryptography-40.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-commit 08dbad8552ecca85d3e38072f94eb864b143d218
-Author: Niklas Hambüchen <mail@nh2.me>
-Date:   Mon Jan 22 12:52:06 2024 +0000
-
-    Cherry-pick fix for CVE-2023-49083
-    
-    Cherry-Picked-From: f09c261ca10a31fe41b1262306db7f8f1da0e48a
-    Cherry-Picked-By: Niklas Hambüchen <mail@nh2.me>
-
-diff --git a/src/cryptography/hazmat/backends/openssl/backend.py b/src/cryptography/hazmat/backends/openssl/backend.py
-index a3fe1bce4..58e7207c4 100644
---- a/src/cryptography/hazmat/backends/openssl/backend.py
-+++ b/src/cryptography/hazmat/backends/openssl/backend.py
-@@ -2383,9 +2383,12 @@ class Backend:
-                 _Reasons.UNSUPPORTED_SERIALIZATION,
-             )
- 
-+        certs: list[x509.Certificate] = []
-+        if p7.d.sign == self._ffi.NULL:
-+            return certs
-+
-         sk_x509 = p7.d.sign.cert
-         num = self._lib.sk_X509_num(sk_x509)
--        certs = []
-         for i in range(num):
-             x509 = self._lib.sk_X509_value(sk_x509, i)
-             self.openssl_assert(x509 != self._ffi.NULL)
-diff --git a/tests/hazmat/primitives/test_pkcs7.py b/tests/hazmat/primitives/test_pkcs7.py
-index 4e61c5ef5..d8170bfb9 100644
---- a/tests/hazmat/primitives/test_pkcs7.py
-+++ b/tests/hazmat/primitives/test_pkcs7.py
-@@ -89,6 +89,12 @@ class TestPKCS7Loading:
-                 mode="rb",
-             )
- 
-+    def test_load_pkcs7_empty_certificates(self, backend):
-+        der = b"\x30\x0B\x06\x09\x2A\x86\x48\x86\xF7\x0D\x01\x07\x02"
-+
-+        certificates = pkcs7.load_der_pkcs7_certificates(der)
-+        assert certificates == []
-+
- 
- # We have no public verification API and won't be adding one until we get
- # some requirements from users so this function exists to give us basic
diff --git a/pkgs/by-name/ce/ceph/old-python-packages/trustme.nix b/pkgs/by-name/ce/ceph/old-python-packages/trustme.nix
deleted file mode 100644
index 31578bcb8d7d..000000000000
--- a/pkgs/by-name/ce/ceph/old-python-packages/trustme.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-# This older version only exists because `ceph` needs it, see its package.
-{
-  lib,
-  buildPythonPackage,
-  cryptography,
-  fetchPypi,
-  idna,
-  pyopenssl,
-  pytestCheckHook,
-  pythonOlder,
-  service-identity,
-}:
-
-buildPythonPackage rec {
-  pname = "trustme";
-  version = "1.1.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-U3Wtf7QnB0vslWWS4NTuKkz02miTThukvPQhcSa8ReY=";
-  };
-
-  propagatedBuildInputs = [
-    cryptography
-    idna
-  ];
-
-  nativeCheckInputs = [
-    pyopenssl
-    pytestCheckHook
-    service-identity
-  ];
-
-  # Some of the tests use localhost networking.
-  __darwinAllowLocalNetworking = true;
-
-  pythonImportsCheck = [ "trustme" ];
-
-  meta = with lib; {
-    description = "High quality TLS certs while you wait, for the discerning tester";
-    homepage = "https://github.com/python-trio/trustme";
-    changelog = "https://trustme.readthedocs.io/en/latest/#change-history";
-    license = with licenses; [
-      mit
-      asl20
-    ];
-    maintainers = with maintainers; [ jfly ];
-  };
-}
diff --git a/pkgs/by-name/ce/ceph/package.nix b/pkgs/by-name/ce/ceph/package.nix
index e3ff5a54a958..ef136a07888b 100644
--- a/pkgs/by-name/ce/ceph/package.nix
+++ b/pkgs/by-name/ce/ceph/package.nix
@@ -1,12 +1,9 @@
 {
   lib,
   stdenv,
-  runCommand,
+  callPackage,
   fetchurl,
-  fetchFromGitHub,
-  fetchPypi,
   fetchpatch2,
-  callPackage,
 
   # Build time
   autoconf,
@@ -14,28 +11,19 @@
   cmake,
   ensureNewerSourcesHook,
   # To see which `fmt` version Ceph upstream recommends, check its `src/fmt` submodule.
-  #
-  # Ceph does not currently build with `fmt_10`; see https://github.com/NixOS/nixpkgs/issues/281027#issuecomment-1899128557
-  # If we want to switch for that before upstream fixes it, use this patch:
-  # https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899648638
-  fmt_9,
+  fmt,
   git,
   libtool,
   makeWrapper,
   nasm,
   pkg-config,
   which,
-  openssl,
 
   # Tests
   nixosTests,
 
   # Runtime dependencies
-
-  # Remove once Ceph supports arrow-cpp >= 20, see:
-  # * https://tracker.ceph.com/issues/71269
-  # * https://github.com/NixOS/nixpkgs/issues/406306
-  ceph-arrow-cpp ? callPackage ./arrow-cpp-19.nix { },
+  arrow-cpp,
   babeltrace,
   # Note when trying to upgrade boost:
   # * When upgrading Ceph, it's recommended to check which boost version Ceph uses on Fedora,
@@ -66,16 +54,14 @@
   libxml2,
   lmdb,
   lttng-ust,
-  # Ceph currently requires >= 5.3
   lua5_4,
   lvm2,
   lz4,
   oath-toolkit,
   openldap,
   parted,
-  python311, # to get an idea which Python versions are supported by Ceph, see upstream `do_cmake.sh` (see `PYBUILD=` variable)
+  python312, # to get an idea which Python versions are supported by Ceph, see upstream `do_cmake.sh` (see `PYBUILD=` variable)
   rdkafka,
-  rocksdb,
   snappy,
   openssh,
   sqlite,
@@ -84,9 +70,6 @@
   zlib,
   zstd,
 
-  # Dependencies of overridden Python dependencies, hopefully we can remove these soon.
-  rustPlatform,
-
   # Optional Dependencies
   curl ? null,
   expat ? null,
@@ -148,15 +131,7 @@ let
   optZfs = shouldUsePkg zfs;
 
   # Downgrade rocksdb, 7.10 breaks ceph
-  rocksdb' = rocksdb.overrideAttrs {
-    version = "7.9.2";
-    src = fetchFromGitHub {
-      owner = "facebook";
-      repo = "rocksdb";
-      rev = "refs/tags/v7.9.2";
-      hash = "sha256-5P7IqJ14EZzDkbjaBvbix04ceGGdlWBuVFH/5dpD5VM=";
-    };
-  };
+  rocksdb = callPackage ./rocksdb_7_9 { };
 
   hasRadosgw = optExpat != null && optCurl != null && optLibedit != null;
 
@@ -194,6 +169,7 @@ let
     maintainers = with lib.maintainers; [
       adev
       ak
+      djds
       johanot
       krav
       nh2
@@ -205,12 +181,31 @@ let
     ];
   };
 
+  python = python312;
+
+  version = "19.2.3";
+
+  src = fetchurl {
+    url = "https://download.ceph.com/tarballs/ceph-${version}.tar.gz";
+    hash = "sha256-zlgp28C81SZbaFJ4yvQk4ZgYz4K/aZqtcISTO8LscSU=";
+  };
+
   ceph-common =
-    with python.pkgs;
+    let
+      inherit (python.pkgs)
+        buildPythonPackage
+        pytestCheckHook
+        pyyaml
+        ;
+    in
     buildPythonPackage {
       pname = "ceph-common";
       format = "setuptools";
-      inherit src version;
+
+      inherit
+        src
+        version
+        ;
 
       sourceRoot = "ceph-${version}/src/python-common";
 
@@ -230,100 +225,6 @@ let
       meta = getMeta "Ceph common module for code shared by manager modules";
     };
 
-  # Watch out for python <> boost compatibility
-  python = python311.override {
-    self = python;
-    packageOverrides =
-      self: super:
-      let
-        bcryptOverrideVersion = "4.0.1";
-      in
-      {
-        # Ceph does not support the following yet:
-        # * `bcrypt` > 4.0
-        # * `cryptography` > 40
-        # See:
-        # * https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899358602
-        # * Upstream issue: https://tracker.ceph.com/issues/63529
-        #   > Python Sub-Interpreter Model Used by ceph-mgr Incompatible With Python Modules Based on PyO3
-        # * Moved to issue: https://tracker.ceph.com/issues/64213
-        #   > MGR modules incompatible with later PyO3 versions - PyO3 modules may only be initialized once per interpreter process
-
-        bcrypt = super.bcrypt.overridePythonAttrs (old: rec {
-          pname = "bcrypt";
-          version = bcryptOverrideVersion;
-          src = fetchPypi {
-            inherit pname version;
-            hash = "sha256-J9N1kDrIJhz+QEf2cJ0W99GNObHskqr3KvmJVSplDr0=";
-          };
-          cargoRoot = "src/_bcrypt";
-          cargoDeps = rustPlatform.fetchCargoVendor {
-            inherit
-              pname
-              version
-              src
-              cargoRoot
-              ;
-            hash = "sha256-8PyCgh/rUO8uynzGdgylAsb5k55dP9fCnf40UOTCR/M=";
-          };
-        });
-
-        # We pin the older `cryptography` 40 here;
-        # this also forces us to pin other packages, see below
-        cryptography = self.callPackage ./old-python-packages/cryptography.nix { };
-
-        # This is the most recent version of `pyopenssl` that's still compatible with `cryptography` 40.
-        # See https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899358602
-        # and https://github.com/pyca/pyopenssl/blob/d9752e44127ba36041b045417af8a0bf16ec4f1e/CHANGELOG.rst#2320-2023-05-30
-        pyopenssl = super.pyopenssl.overridePythonAttrs (old: rec {
-          version = "23.1.1";
-          src = fetchPypi {
-            pname = "pyOpenSSL";
-            inherit version;
-            hash = "sha256-hBSYub7GFiOxtsR+u8AjZ8B9YODhlfGXkIF/EMyNsLc=";
-          };
-          disabledTests = old.disabledTests or [ ] ++ [
-            "test_export_md5_digest"
-          ];
-          disabledTestPaths = old.disabledTestPaths or [ ] ++ [
-            "tests/test_ssl.py"
-          ];
-          propagatedBuildInputs = old.propagatedBuildInputs or [ ] ++ [
-            self.flaky
-          ];
-          # hack: avoid building docs due to incompatibility with current sphinx
-          nativeBuildInputs = [ openssl ]; # old.nativeBuildInputs but without sphinx*
-          outputs = lib.filter (o: o != "doc") old.outputs;
-        });
-
-        # This is the most recent version of `trustme` that's still compatible with `cryptography` 40.
-        # See https://github.com/NixOS/nixpkgs/issues/359723
-        # and https://github.com/python-trio/trustme/commit/586f7759d5c27beb44da60615a71848eb2a5a490
-        trustme = self.callPackage ./old-python-packages/trustme.nix { };
-
-        fastapi = super.fastapi.overridePythonAttrs (old: {
-          # Flaky test:
-          #     ResourceWarning: Unclosed <MemoryObjectSendStream>
-          # Unclear whether it's flaky in general or only in this overridden package set.
-          doCheck = false;
-        });
-
-        # Ceph does not support `kubernetes` >= 19, see:
-        #     https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1900324090
-        kubernetes = super.kubernetes.overridePythonAttrs (old: rec {
-          version = "18.20.0";
-          src = fetchFromGitHub {
-            owner = "kubernetes-client";
-            repo = "python";
-            rev = "v${version}";
-            sha256 = "1sawp62j7h0yksmg9jlv4ik9b9i1a1w9syywc9mv8x89wibf5ql1";
-            fetchSubmodules = true;
-          };
-        });
-
-      };
-  };
-
   boost' = boost183.override {
     enablePython = true;
     inherit python;
@@ -373,16 +274,14 @@ let
     ]
   );
   inherit (ceph-python-env.python) sitePackages;
-
-  version = "19.2.3";
-  src = fetchurl {
-    url = "https://download.ceph.com/tarballs/ceph-${version}.tar.gz";
-    hash = "sha256-zlgp28C81SZbaFJ4yvQk4ZgYz4K/aZqtcISTO8LscSU=";
-  };
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ceph";
-  inherit src version;
+
+  inherit
+    src
+    version
+    ;
 
   patches = [
     ./patches/boost-1.85.patch
@@ -418,13 +317,25 @@ stdenv.mkDerivation {
       url = "https://github.com/ceph/ceph/commit/9b38df488d7101b02afa834ea518fd52076d582a.patch?full_index=1";
       hash = "sha256-VcbJhCGTUdNISBd6P96Mm5M3fFVmZ8r7pMl+srQmnIQ=";
     })
+
+    # Remove once Ceph supports arrow-cpp >= 20, see:
+    # * https://tracker.ceph.com/issues/71269
+    # * https://github.com/NixOS/nixpkgs/issues/406306
+    # Patch from: https://github.com/ceph/s3select/pull/169
+    (fetchpatch2 {
+      name = "ceph-s3select-arrow-20-compat.patch";
+      url = "https://github.com/ceph/s3select/commit/58fe02f8c93cd7f4102b435ee7233aa555c7c305.patch";
+      hash = "sha256-RBNBZW8esbauDXM92y/pZOjDJCcvUkAeE+G8OJj84G0=";
+      stripLen = 1;
+      extraPrefix = "src/s3select/";
+    })
   ];
 
   nativeBuildInputs = [
     autoconf # `autoreconf` is called, e.g. for `qatlib_ext`
     automake # `aclocal` is called, e.g. for `qatlib_ext`
     cmake
-    fmt_9
+    fmt
     git
     makeWrapper
     libtool # used e.g. for `qatlib_ext`
@@ -443,7 +354,7 @@ stdenv.mkDerivation {
   buildInputs =
     cryptoLibsMap.${cryptoStr}
     ++ [
-      ceph-arrow-cpp
+      arrow-cpp
       babeltrace
       boost'
       bzip2
@@ -474,7 +385,7 @@ stdenv.mkDerivation {
       optYasm
       parted # according to `debian/control` file, used by `src/ceph-volume/ceph_volume/util/disk.py`
       rdkafka
-      rocksdb'
+      rocksdb
       snappy
       openssh # according to `debian/control` file, `ssh` command used by `cephadm`
       sqlite
@@ -525,10 +436,10 @@ stdenv.mkDerivation {
     unset AS
 
     substituteInPlace src/common/module.c \
-      --replace "char command[128];" "char command[256];" \
-      --replace "/sbin/modinfo"  "${kmod}/bin/modinfo" \
-      --replace "/sbin/modprobe" "${kmod}/bin/modprobe" \
-      --replace "/bin/grep" "${gnugrep}/bin/grep"
+      --replace-fail "char command[128];" "char command[256];" \
+      --replace-fail "/sbin/modinfo"  "${kmod}/bin/modinfo" \
+      --replace-fail "/sbin/modprobe" "${kmod}/bin/modprobe" \
+      --replace-fail "/bin/grep" "${gnugrep}/bin/grep"
 
     # Patch remount to use full path to mount(8), otherwise ceph-fuse fails when run
     # from a systemd unit for example.
@@ -548,6 +459,7 @@ stdenv.mkDerivation {
   '';
 
   cmakeFlags = [
+    "-DWITH_PYTHON3=${python.pythonVersion}"
     "-DCMAKE_INSTALL_DATADIR=${placeholder "lib"}/lib"
 
     "-DWITH_CEPHFS_SHELL:BOOL=ON"
@@ -644,9 +556,9 @@ stdenv.mkDerivation {
   meta = getMeta "Distributed storage system";
 
   passthru = {
-    inherit version;
-    inherit python; # to be able to test our overridden packages above individually with `nix-build -A`
-    arrow-cpp = ceph-arrow-cpp;
+    version = finalAttrs.version;
+    inherit python;
+
     tests = {
       inherit (nixosTests)
         ceph-multi-node
@@ -656,4 +568,4 @@ stdenv.mkDerivation {
         ;
     };
   };
-}
+})
diff --git a/pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix b/pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix
new file mode 100644
index 000000000000..b424e2280cae
--- /dev/null
+++ b/pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix
@@ -0,0 +1,138 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  bzip2,
+  lz4,
+  snappy,
+  zlib,
+  zstd,
+  windows,
+  enableJemalloc ? false,
+  jemalloc,
+  enableLiburing ? stdenv.hostPlatform.isLinux,
+  enableLite ? false,
+  enableShared ? !stdenv.hostPlatform.isStatic,
+  sse42Support ? stdenv.hostPlatform.sse4_2Support,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rocksdb";
+  version = "7.9.2";
+
+  src = fetchFromGitHub {
+    owner = "facebook";
+    repo = finalAttrs.pname;
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-5P7IqJ14EZzDkbjaBvbix04ceGGdlWBuVFH/5dpD5VM=";
+    fetchSubmodules = true;
+  };
+
+  patches = lib.optional (
+    lib.versionAtLeast finalAttrs.version "6.29.3" && enableLiburing
+  ) ./patches/fix-findliburing.patch;
+
+  postPatch = ''
+    # Fix gcc-13 build failures due to missing <cstdint> and
+    # <system_error> includes, fixed upstyream sice 8.x
+    sed -e '1i #include <cstdint>' -i db/compaction/compaction_iteration_stats.h
+    sed -e '1i #include <cstdint>' -i table/block_based/data_block_hash_index.h
+    sed -e '1i #include <cstdint>' -i util/string_util.h
+    sed -e '1i #include <cstdint>' -i include/rocksdb/utilities/checkpoint.h
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  propagatedBuildInputs = [
+    bzip2
+    lz4
+    snappy
+    zlib
+    zstd
+  ];
+
+  buildInputs =
+    lib.optional enableJemalloc jemalloc
+    ++ lib.optional stdenv.hostPlatform.isMinGW windows.mingw_w64_pthreads;
+
+  outputs = [
+    "out"
+    "tools"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString (
+    lib.optionals stdenv.cc.isGNU [
+      "-Wno-error=deprecated-copy"
+      "-Wno-error=pessimizing-move"
+      # Needed with GCC 12
+      "-Wno-error=format-truncation"
+      "-Wno-error=maybe-uninitialized"
+    ]
+    ++ lib.optionals stdenv.cc.isClang [
+      "-Wno-error=unused-private-field"
+      "-faligned-allocation"
+      "-Wno-error=unused-but-set-variable"
+    ]
+  );
+
+  cmakeFlags = [
+    "-DPORTABLE=1"
+    "-DWITH_JEMALLOC=${if enableJemalloc then "1" else "0"}"
+    "-DWITH_JNI=0"
+    "-DWITH_BENCHMARK_TOOLS=0"
+    "-DWITH_TESTS=1"
+    "-DWITH_TOOLS=0"
+    "-DWITH_CORE_TOOLS=1"
+    "-DWITH_BZ2=1"
+    "-DWITH_LZ4=1"
+    "-DWITH_SNAPPY=1"
+    "-DWITH_ZLIB=1"
+    "-DWITH_ZSTD=1"
+    "-DWITH_GFLAGS=0"
+    "-DUSE_RTTI=1"
+    "-DROCKSDB_INSTALL_ON_WINDOWS=YES" # harmless elsewhere
+    (lib.optional sse42Support "-DFORCE_SSE42=1")
+    (lib.optional enableLite "-DROCKSDB_LITE=1")
+    "-DFAIL_ON_WARNINGS=${if stdenv.hostPlatform.isMinGW then "NO" else "YES"}"
+  ]
+  ++ lib.optional (!enableShared) "-DROCKSDB_BUILD_SHARED=0";
+
+  # otherwise "cc1: error: -Wformat-security ignored without -Wformat [-Werror=format-security]"
+  hardeningDisable = lib.optional stdenv.hostPlatform.isWindows "format";
+
+  preInstall = ''
+    mkdir -p $tools/bin
+    cp tools/{ldb,sst_dump}${stdenv.hostPlatform.extensions.executable} $tools/bin/
+  ''
+  + lib.optionalString stdenv.isDarwin ''
+    ls -1 $tools/bin/* | xargs -I{} install_name_tool -change "@rpath/librocksdb.7.dylib" $out/lib/librocksdb.dylib {}
+  ''
+  + lib.optionalString (stdenv.isLinux && enableShared) ''
+    ls -1 $tools/bin/* | xargs -I{} patchelf --set-rpath $out/lib:${stdenv.cc.cc.lib}/lib {}
+  '';
+
+  # Old version doesn't ship the .pc file, new version puts wrong paths in there.
+  postFixup = ''
+    if [ -f "$out"/lib/pkgconfig/rocksdb.pc ]; then
+      substituteInPlace "$out"/lib/pkgconfig/rocksdb.pc \
+        --replace '="''${prefix}//' '="/'
+    fi
+  '';
+
+  meta = with lib; {
+    homepage = "https://rocksdb.org";
+    description = "A library that provides an embeddable, persistent key-value store for fast storage";
+    changelog = "https://github.com/facebook/rocksdb/raw/v${version}/HISTORY.md";
+    license = licenses.asl20;
+    platforms = platforms.all;
+    maintainers = with maintainers; [
+      adev
+      djds
+      magenbluten
+    ];
+  };
+})
diff --git a/pkgs/by-name/ce/ceph/rocksdb_7_9/patches/fix-findliburing.patch b/pkgs/by-name/ce/ceph/rocksdb_7_9/patches/fix-findliburing.patch
new file mode 100644
index 000000000000..c546577813ce
--- /dev/null
+++ b/pkgs/by-name/ce/ceph/rocksdb_7_9/patches/fix-findliburing.patch
@@ -0,0 +1,29 @@
+From 23432b7958ecea64b49ba680767ea5dc696768c9 Mon Sep 17 00:00:00 2001
+From: Benjamin Lee <benjamin@computer.surgery>
+Date: Sun, 26 May 2024 17:17:01 -0700
+Subject: [PATCH] fix findliburing
+
+`find_package(... NAMES lib*)` is basically always wrong. The previous
+code was just hardcoding the static library path to work around the fact
+that this doesn't work. This breaks the build when only dynamic liburing
+builds are available.
+---
+ cmake/modules/Finduring.cmake | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/cmake/modules/Finduring.cmake b/cmake/modules/Finduring.cmake
+index 8cb14cb27..87f2df474 100644
+--- a/cmake/modules/Finduring.cmake
++++ b/cmake/modules/Finduring.cmake
+@@ -7,7 +7,7 @@
+ find_path(uring_INCLUDE_DIR
+   NAMES liburing.h)
+ find_library(uring_LIBRARIES
+-  NAMES liburing.a liburing)
++  NAMES uring)
+ 
+ include(FindPackageHandleStandardArgs)
+ find_package_handle_standard_args(uring
+-- 
+2.44.0
+
