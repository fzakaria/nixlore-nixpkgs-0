From: "Chase Dillard" <c.dillard@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ceph: remove python overrides
Date: Fri, 27 Feb 2026 17:56:01 +0000
Message-ID: <494887.patch.ae2d075129f0@nixpkgs.nixlore.dev>
In-Reply-To: <494887@nixpkgs.nixlore.dev>
References: <494887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494887/commits/ae2d075129f0c569b880230a6d4a6ff61c4bfba5
X-GitHub-Login: Risa-G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/ceph/arrow-cpp-19.nix         |   4 +-
 .../cryptography-vectors.nix                  |  36 -----
 .../ceph/old-python-packages/cryptography.nix | 136 ------------------
 ...or-CVE-2023-49083-on-cryptography-40.patch |  44 ------
 .../ce/ceph/old-python-packages/trustme.nix   |  49 -------
 pkgs/by-name/ce/ceph/package.nix              | 114 +++------------
 6 files changed, 22 insertions(+), 361 deletions(-)
 delete mode 100644 pkgs/by-name/ce/ceph/old-python-packages/cryptography-vectors.nix
 delete mode 100644 pkgs/by-name/ce/ceph/old-python-packages/cryptography.nix
 delete mode 100644 pkgs/by-name/ce/ceph/old-python-packages/python-cryptography-Cherry-pick-fix-for-CVE-2023-49083-on-cryptography-40.patch
 delete mode 100644 pkgs/by-name/ce/ceph/old-python-packages/trustme.nix

diff --git a/pkgs/by-name/ce/ceph/arrow-cpp-19.nix b/pkgs/by-name/ce/ceph/arrow-cpp-19.nix
index 549ca5e77f17..40dc8a2d3ec8 100644
--- a/pkgs/by-name/ce/ceph/arrow-cpp-19.nix
+++ b/pkgs/by-name/ce/ceph/arrow-cpp-19.nix
@@ -23,7 +23,7 @@
       "transfer"
     ];
   },
-  boost,
+  boost187,
   brotli,
   bzip2,
   cmake,
@@ -155,7 +155,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
   buildInputs = [
-    boost
+    boost187
     brotli
     bzip2
     flatbuffers
diff --git a/pkgs/by-name/ce/ceph/old-python-packages/cryptography-vectors.nix b/pkgs/by-name/ce/ceph/old-python-packages/cryptography-vectors.nix
deleted file mode 100644
index 74bc41127e8e..000000000000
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
-  meta = {
-    description = "Test vectors for the cryptography package";
-    homepage = "https://cryptography.io/en/latest/development/test-vectors/";
-    # Source: https://github.com/pyca/cryptography/tree/master/vectors;
-    license = with lib.licenses; [
-      asl20
-      bsd3
-    ];
-    maintainers = with lib.maintainers; [ nh2 ];
-  };
-}
diff --git a/pkgs/by-name/ce/ceph/old-python-packages/cryptography.nix b/pkgs/by-name/ce/ceph/old-python-packages/cryptography.nix
deleted file mode 100644
index 5fdee3f12b7f..000000000000
--- a/pkgs/by-name/ce/ceph/old-python-packages/cryptography.nix
+++ /dev/null
@@ -1,136 +0,0 @@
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
-  setuptools-rust,
-  openssl,
-  isPyPy,
-  cffi,
-  pkg-config,
-  pytestCheckHook,
-  pretend,
-  libiconv,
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
-  build-system = [
-    setuptools-rust
-  ];
-
-  nativeBuildInputs = [
-    rustPlatform.cargoSetupHook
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
-  ];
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
-  meta = {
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
-      "https://cryptography.io/en/latest/changelog/#v" + lib.replaceStrings [ "." ] [ "-" ] version;
-    license = with lib.licenses; [
-      asl20
-      bsd3
-      psfl
-    ];
-    maintainers = with lib.maintainers; [ nh2 ];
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
index bad001851c96..000000000000
--- a/pkgs/by-name/ce/ceph/old-python-packages/trustme.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-# This older version only exists because `ceph` needs it, see its package.
-{
-  lib,
-  buildPythonPackage,
-  cryptography,
-  fetchPypi,
-  idna,
-  pyopenssl,
-  pytestCheckHook,
-  service-identity,
-}:
-
-buildPythonPackage rec {
-  pname = "trustme";
-  version = "1.1.0";
-  format = "setuptools";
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
-  meta = {
-    description = "High quality TLS certs while you wait, for the discerning tester";
-    homepage = "https://github.com/python-trio/trustme";
-    changelog = "https://trustme.readthedocs.io/en/latest/#change-history";
-    license = with lib.licenses; [
-      mit
-      asl20
-    ];
-    maintainers = with lib.maintainers; [ jfly ];
-  };
-}
diff --git a/pkgs/by-name/ce/ceph/package.nix b/pkgs/by-name/ce/ceph/package.nix
index 8ae6e0c3d964..a5e10e3a349b 100644
--- a/pkgs/by-name/ce/ceph/package.nix
+++ b/pkgs/by-name/ce/ceph/package.nix
@@ -76,7 +76,7 @@
   oath-toolkit,
   openldap,
   parted,
-  python311, # to get an idea which Python versions are supported by Ceph, see upstream `do_cmake.sh` (see `PYBUILD=` variable)
+  python313, # to get an idea which Python versions are supported by Ceph, see upstream `do_cmake.sh` (see `PYBUILD=` variable)
   rdkafka,
   rocksdb,
   snappy,
@@ -143,6 +143,7 @@
 assert cryptopp != null || (nss != null && nspr != null);
 
 let
+  python = python313;
   shouldUsePkg =
     pkg: if pkg != null && lib.meta.availableOn stdenv.hostPlatform pkg then pkg else null;
 
@@ -249,98 +250,23 @@ let
     };
 
   # Watch out for python <> boost compatibility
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
+  # python = python313.override {
+  #   self = python;
+  #   packageOverrides =
+  #     self: super:
+  #     {
+  #       kubernetes = super.kubernetes.overridePythonAttrs (old: rec {
+  #         version = "18.20.0";
+  #         src = fetchFromGitHub {
+  #           owner = "kubernetes-client";
+  #           repo = "python";
+  #           rev = "v${version}";
+  #           sha256 = "1sawp62j7h0yksmg9jlv4ik9b9i1a1w9syywc9mv8x89wibf5ql1";
+  #           fetchSubmodules = true;
+  #         };
+  #       });
+  #     };
+  # };
 
   boost' = boost187.override {
     enablePython = true;
@@ -353,7 +279,7 @@ let
       ceph-common
 
       # build time
-      cython_0
+      cython
 
       # debian/control
       bcrypt
