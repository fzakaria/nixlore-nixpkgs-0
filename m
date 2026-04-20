From: "Jasper Chan" <jasperchan515@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bravado: init at 12.0.1
Date: Mon, 20 Apr 2026 22:17:04 +0000
Message-ID: <511895.patch.7f3c12488ccf@nixpkgs.nixlore.dev>
In-Reply-To: <511895@nixpkgs.nixlore.dev>
References: <511895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511895/commits/7f3c12488ccf20156e9b5b7d6bbc77f671433583
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/bravado/default.nix        | 84 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/python-modules/bravado/default.nix

diff --git a/pkgs/development/python-modules/bravado/default.nix b/pkgs/development/python-modules/bravado/default.nix
new file mode 100644
index 000000000000..5849ddd4666e
--- /dev/null
+++ b/pkgs/development/python-modules/bravado/default.nix
@@ -0,0 +1,84 @@
+{
+  stdenv,
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  # build inputs
+  bravado-core,
+  monotonic,
+  msgpack,
+  python-dateutil,
+  pyyaml,
+  requests,
+  simplejson,
+  six,
+  typing-extensions,
+  # check inputs
+  pytestCheckHook,
+  bottle,
+  ephemeral-port-reserve,
+  httpretty,
+  mock,
+}:
+
+buildPythonPackage rec {
+  pname = "bravado";
+  version = "12.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Yelp";
+    repo = "bravado";
+    tag = "v${version}";
+    hash = "sha256-Bavi3RGysBs2OygGndPt2B7iT2WDaenTespvXGn3uyo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    bravado-core
+    monotonic
+    msgpack
+    python-dateutil
+    pyyaml
+    requests
+    simplejson
+    six
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  checkInputs = [
+    bottle
+    ephemeral-port-reserve
+    httpretty
+    mock
+  ];
+
+  pythonImportsCheck = [ "bravado" ];
+
+  pytestFlagsArray = [
+    # Avoid 'import file mismatch' error
+    "--import-mode=importlib"
+  ];
+
+  disabledTestPaths = [
+    # fido not currently available on nixpkgs
+    "tests/fido_client"
+    "tests/integration/fido_client_test.py"
+  ]
+  # Throws 'PermissionError: [Errno 1] Operation not permitted'
+  ++ lib.optional stdenv.hostPlatform.isDarwin "tests/integration/requests_client_test.py";
+
+  meta = {
+    description = "Bravado is a python client library for Swagger 2.0 services";
+    homepage = "https://github.com/Yelp/bravado";
+    changelog = "https://github.com/Yelp/bravado/blob/v${version}/CHANGELOG.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      gigahawk
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 54eb41cdff2c..7064d8f95f9a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2291,6 +2291,8 @@ self: super: with self; {
 
   braq = callPackage ../development/python-modules/braq { };
 
+  bravado = callPackage ../development/python-modules/bravado { };
+
   bravado-core = callPackage ../development/python-modules/bravado-core { };
 
   bravia-tv = callPackage ../development/python-modules/bravia-tv { };
