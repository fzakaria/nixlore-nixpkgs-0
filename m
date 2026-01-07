From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.looptime: init at 0.7
Date: Wed, 07 Jan 2026 11:50:31 +0000
Message-ID: <477715.patch.f271c68080d4@nixpkgs.nixlore.dev>
In-Reply-To: <477715@nixpkgs.nixlore.dev>
References: <477715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477715/commits/f271c68080d48b3e0fc38704f216d48b9a5788ea
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/looptime/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/looptime/default.nix

diff --git a/pkgs/development/python-modules/looptime/default.nix b/pkgs/development/python-modules/looptime/default.nix
new file mode 100644
index 000000000000..6cbe673d6ba6
--- /dev/null
+++ b/pkgs/development/python-modules/looptime/default.nix
@@ -0,0 +1,44 @@
+{
+  async-timeout,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "looptime";
+  version = "0.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nolar";
+    repo = "looptime";
+    tag = finalAttrs.version;
+    hash = "sha256-nQNGE/o5QNAw4OSs+O5oWiq+JX+ShV6njOHkn1IlvtE=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  pythonImportsCheck = [ "looptime" ];
+
+  nativeCheckInputs = [
+    async-timeout
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/nolar/looptime/releases/tag/${finalAttrs.src.tag}";
+    description = "Time dilation & contraction in asyncio event loops (in tests)";
+    homepage = "https://github.com/nolar/looptime";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7dc2bdeb01fd..9920b4671d11 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9100,6 +9100,8 @@ self: super: with self; {
 
   loompy = callPackage ../development/python-modules/loompy { };
 
+  looptime = callPackage ../development/python-modules/looptime { };
+
   loopy = callPackage ../development/python-modules/loopy { };
 
   looseversion = callPackage ../development/python-modules/looseversion { };
