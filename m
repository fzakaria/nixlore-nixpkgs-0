From: "ZeHuaJun" <zehuajun@zehuajun.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nitypes: init at 1.1.0
Date: Tue, 01 Sep 2026 13:03:45 +0000
Message-ID: <558789.patch.c17dac869777@nixpkgs.nixlore.dev>
In-Reply-To: <558789@nixpkgs.nixlore.dev>
References: <558789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558789/commits/c17dac86977748b5ce2decd5236477a913a5518b
X-GitHub-Login: zehuajun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nitypes/default.nix        | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/nitypes/default.nix

diff --git a/pkgs/development/python-modules/nitypes/default.nix b/pkgs/development/python-modules/nitypes/default.nix
new file mode 100644
index 000000000000..50354c10b3c2
--- /dev/null
+++ b/pkgs/development/python-modules/nitypes/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hightime,
+  numpy,
+  poetry-core,
+  pytest-benchmark,
+  pytest-cov-stub,
+  pytest-doctestplus,
+  pytest-mock,
+  pytestCheckHook,
+  tomlkit,
+  tzlocal,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "nitypes";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ni";
+    repo = "nitypes-python";
+    tag = finalAttrs.version;
+    hash = "sha256-gUHu5Bp9qJGX3gTRVmE5J/86zpcSrlypKBkan9LZY2s=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    hightime
+    numpy
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-doctestplus
+    pytest-mock
+    pytest-benchmark
+    tomlkit
+    tzlocal
+  ];
+
+  pythonImportsCheck = [ "nitypes" ];
+
+  meta = {
+    changelog = "https://github.com/ni/nitypes-python/releases/tag/${finalAttrs.version}";
+    description = "Data types for NI Python APIs";
+    homepage = "https://github.com/ni/nitypes-python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ zehuajun ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9fc235e87a89..ca354656cb7a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12036,6 +12036,8 @@ self: super: with self; {
 
   nitrokey = callPackage ../development/python-modules/nitrokey { };
 
+  nitypes = callPackage ../development/python-modules/nitypes { };
+
   niworkflows = callPackage ../development/python-modules/niworkflows { };
 
   nix-kernel = callPackage ../development/python-modules/nix-kernel { inherit (pkgs) nix; };
