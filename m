From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.pulsar-client: 3.9.0 -> 3.10.0
Date: Mon, 13 Apr 2026 18:13:35 +0000
Message-ID: <509656.patch.02d1c9ad58d5@nixpkgs.nixlore.dev>
In-Reply-To: <509656@nixpkgs.nixlore.dev>
References: <509656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509656/commits/02d1c9ad58d56732a5ae2412981aca62ac4777fa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/apache/pulsar-client-python/compare/v3.9.0...v3.10.0

Changelog: https://github.com/apache/pulsar-client-python/releases/tag/v3.10.0
---
 .../python-modules/pulsar-client/default.nix  | 28 +++++++++++--------
 .../pulsar-client/fix-libpulsar-4.patch       | 23 +++++++++++++++
 2 files changed, 40 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/development/python-modules/pulsar-client/fix-libpulsar-4.patch

diff --git a/pkgs/development/python-modules/pulsar-client/default.nix b/pkgs/development/python-modules/pulsar-client/default.nix
index cfe1cfa6b322..cc79373e4e85 100644
--- a/pkgs/development/python-modules/pulsar-client/default.nix
+++ b/pkgs/development/python-modules/pulsar-client/default.nix
@@ -3,8 +3,10 @@
   buildPythonPackage,
   fetchFromGitHub,
 
-  # build
+  # build-system
   setuptools,
+
+  # nativeBuildInputs
   cmake,
   pkg-config,
 
@@ -13,29 +15,34 @@
   pybind11,
   certifi,
 
-  # optional dependencies
+  # optional-dependencies
   fastavro,
   grpcio,
   prometheus-client,
   protobuf,
   ratelimit,
 
-  # test
+  # tests
   unittestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pulsar-client";
-  version = "3.9.0";
+  version = "3.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "pulsar-client-python";
-    tag = "v${version}";
-    hash = "sha256-TxX+om+uKjZlgG10qcLAddiUisBWLxBfBSHEHGix1d4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZmuZskkviHantE5vOJd0Di8aqu086G36TQJoEFW2VaY=";
   };
 
+  patches = [
+    # Remove TLS bindings removed in libpulsar 4.x
+    ./fix-libpulsar-4.patch
+  ];
+
   build-system = [
     setuptools
   ];
@@ -67,13 +74,12 @@ buildPythonPackage rec {
       ratelimit
     ];
     avro = [ fastavro ];
-    all = lib.concatAttrValues (lib.removeAttrs optional-dependencies [ "all" ]);
   };
 
   nativeCheckInputs = [
     unittestCheckHook
   ]
-  ++ optional-dependencies.all;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   unittestFlagsArray = [
     "-s"
@@ -87,8 +93,8 @@ buildPythonPackage rec {
   meta = {
     description = "Apache Pulsar Python client library";
     homepage = "https://pulsar.apache.org/docs/next/client-libraries-python/";
-    changelog = "https://github.com/apache/pulsar-client-python/releases/tag/${src.tag}";
+    changelog = "https://github.com/apache/pulsar-client-python/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/pulsar-client/fix-libpulsar-4.patch b/pkgs/development/python-modules/pulsar-client/fix-libpulsar-4.patch
new file mode 100644
index 000000000000..dfa55fb64dc8
--- /dev/null
+++ b/pkgs/development/python-modules/pulsar-client/fix-libpulsar-4.patch
@@ -0,0 +1,23 @@
+Remove TLS bindings that were removed in libpulsar 4.x.
+
+isUseTls/setUseTls were removed because TLS is now inferred from the
+service URL scheme. getTlsTrustCertsFilePath getter was also removed.
+
+This matches upstream's fix in v3.11.0-candidate-1.
+
+--- a/src/config.cc
++++ b/src/config.cc
+@@ -174,11 +174,8 @@ void export_config(module_& m) {
+         .def("stats_interval_in_seconds", &ClientConfiguration::getStatsIntervalInSeconds)
+         .def("stats_interval_in_seconds", &ClientConfiguration::setStatsIntervalInSeconds,
+              return_value_policy::reference)
+-        .def("use_tls", &ClientConfiguration::isUseTls)
+-        .def("use_tls", &ClientConfiguration::setUseTls, return_value_policy::reference)
+-        .def("tls_trust_certs_file_path", &ClientConfiguration::getTlsTrustCertsFilePath,
+-             return_value_policy::copy)
+-        .def("tls_trust_certs_file_path", &ClientConfiguration::setTlsTrustCertsFilePath,
++        .def("tls_trust_certs_file_path",
++             &ClientConfiguration::setTlsTrustCertsFilePath,
+              return_value_policy::reference)
+         .def("tls_private_key_file_path", &ClientConfiguration::getTlsPrivateKeyFilePath,
+              return_value_policy::copy)
