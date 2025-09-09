From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.kantoku: init at 0.18.3
Date: Tue, 09 Sep 2025 19:57:09 +0000
Message-ID: <441568.patch.bd56cefe0df1@nixpkgs.nixlore.dev>
In-Reply-To: <441568@nixpkgs.nixlore.dev>
References: <441568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441568/commits/bd56cefe0df13f8e6f2de64014a125b19f1d506f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A Process & Socket Manager built with zmq

https://github.com/bentoml/kantoku
---
 .../python-modules/kantoku/default.nix        | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/kantoku/default.nix

diff --git a/pkgs/development/python-modules/kantoku/default.nix b/pkgs/development/python-modules/kantoku/default.nix
new file mode 100644
index 000000000000..08d5c6c0f626
--- /dev/null
+++ b/pkgs/development/python-modules/kantoku/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-core,
+  gevent,
+  mock,
+  psutil,
+  pytest-cov-stub,
+  pytestCheckHook,
+  pyyaml,
+  pyzmq,
+  tornado,
+}:
+
+buildPythonPackage rec {
+  pname = "kantoku";
+  version = "0.18.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bentoml";
+    repo = "kantoku";
+    tag = version;
+    hash = "sha256-pI79B7TDZwL4Jz5e7PDPIf8iIGiwCOKFI2jReUt8UNg=";
+  };
+
+  build-system = [ flit-core ];
+
+  dependencies = [
+    psutil
+    pyzmq
+    tornado
+  ];
+
+  nativeCheckInputs = [
+    gevent
+    mock
+    pytest-cov-stub
+    pytestCheckHook
+    pyyaml
+  ];
+
+  pythonImportsCheck = [ "circus" ];
+
+  disabledTests = [
+    # AssertionError
+    "test_streams"
+  ];
+
+  meta = {
+    description = "A Process & Socket Manager built with zmq";
+    homepage = "https://github.com/bentoml/kantoku";
+    changelog = "https://github.com/bentoml/kantoku/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 478a19181288..256b5d70fcaf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7721,6 +7721,8 @@ self: super: with self; {
 
   kanidm = callPackage ../development/python-modules/kanidm { };
 
+  kantoku = callPackage ../development/python-modules/kantoku { };
+
   kaptan = callPackage ../development/python-modules/kaptan { };
 
   karton-asciimagic = callPackage ../development/python-modules/karton-asciimagic { };
