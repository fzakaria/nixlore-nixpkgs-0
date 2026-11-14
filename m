From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.aioquic_1_2: move to proper package
Date: Sat, 14 Nov 2026 21:52:13 +0000
Message-ID: <588368.patch.f495b8e18353@nixpkgs.nixlore.dev>
In-Reply-To: <588368@nixpkgs.nixlore.dev>
References: <588368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588368/commits/f495b8e183536ac0bd693d3f3183f5df6bd8261d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aioquic_1_2/default.nix    | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 10 +---
 2 files changed, 61 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/python-modules/aioquic_1_2/default.nix

diff --git a/pkgs/development/python-modules/aioquic_1_2/default.nix b/pkgs/development/python-modules/aioquic_1_2/default.nix
new file mode 100644
index 000000000000..7454d75db91f
--- /dev/null
+++ b/pkgs/development/python-modules/aioquic_1_2/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  certifi,
+  cryptography,
+  fetchFromGitHub,
+  mitmproxy,
+  openssl,
+  pylsqpack,
+  pyopenssl,
+  pytestCheckHook,
+  setuptools,
+  service-identity,
+}:
+
+buildPythonPackage rec {
+  pname = "aioquic";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "aiortc";
+    repo = "aioquic";
+    tag = version;
+    hash = "sha256-SAgE/p4x0utaAxfaS6Lt6/JZYPLvBNmQbxc2Yiw/8os=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    certifi
+    cryptography
+    pylsqpack
+    pyopenssl
+    service-identity
+  ];
+
+  buildInputs = [ openssl ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # QUIC needs UDP/multicast not available in sandbox.
+    "test_connect_and_serve_ipv4"
+  ];
+
+  pythonImportsCheck = [ "aioquic" ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Implementation of QUIC and HTTP/3";
+    homepage = "https://github.com/aiortc/aioquic";
+    changelog = "https://github.com/aiortc/aioquic/blob/${version}/docs/changelog.rst";
+    license = lib.licenses.bsd3;
+    # This package will be dropped as soon as mitmproxy supports a newer version, unless someone else steps up
+    inherit (mitmproxy.meta) maintainers;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d097bd269e65..11fba40ba217 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -508,15 +508,7 @@ self: super: with self; {
 
   aioquic = callPackage ../development/python-modules/aioquic { };
 
-  aioquic_1_2 = self.aioquic.overrideAttrs rec {
-    version = "1.2.0";
-
-    src = pkgs.fetchPypi {
-      pname = "aioquic";
-      inherit version;
-      hash = "sha256-+RJjuz9xlIxciRW01Q7jcABPIKQW9n+rPcyQVWx+cZk=";
-    };
-  };
+  aioquic_1_2 = callPackage ../development/python-modules/aioquic_1_2 { };
 
   aioraven = callPackage ../development/python-modules/aioraven { };
 
