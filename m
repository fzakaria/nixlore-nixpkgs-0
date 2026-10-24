From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.protobuf-py-pure: init at 0.7.0
Date: Sat, 24 Oct 2026 16:05:18 +0000
Message-ID: <578364.patch.3442d4a09726@nixpkgs.nixlore.dev>
In-Reply-To: <578364@nixpkgs.nixlore.dev>
References: <578364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578364/commits/3442d4a09726062fe4a91618c6f91bae14f24787
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pure Python implementation of protobuf-py, idiomatic Protocol
Buffers for Python

ttps://pypi.org/project/protobuf-py-pure
---
 .../protobuf-py-pure/default.nix              | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/protobuf-py-pure/default.nix

diff --git a/pkgs/development/python-modules/protobuf-py-pure/default.nix b/pkgs/development/python-modules/protobuf-py-pure/default.nix
new file mode 100644
index 000000000000..a1272d52f58c
--- /dev/null
+++ b/pkgs/development/python-modules/protobuf-py-pure/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  uv-build,
+  typing-extensions,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "protobuf-py-pure";
+  version = "0.7.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "protobuf_py_pure";
+    inherit (finalAttrs) version;
+    hash = "sha256-RyujC08dipXIK4jcKquklk3j4YP9dZM0OEXkSpL3jt4=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.13,<0.14" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [ typing-extensions ];
+
+  pythonImportsCheck = [ "protobuf" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Pure Python implementation of protobuf-py, idiomatic Protocol Buffers for Python";
+    homepage = "https://pypi.org/project/protobuf-py-pure";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9acd77c6593a..0fa0504001c8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14179,6 +14179,8 @@ self: super: with self; {
 
   protobuf-py-ext = callPackage ../development/python-modules/protobuf-py-ext { };
 
+  protobuf-py-pure = callPackage ../development/python-modules/protobuf-py-pure { };
+
   protobuf3-to-dict = callPackage ../development/python-modules/protobuf3-to-dict { };
 
   # Protobuf 4.x
