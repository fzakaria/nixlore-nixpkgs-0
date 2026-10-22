From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dllist: init at 2.0.0
Date: Thu, 22 Oct 2026 06:14:26 +0000
Message-ID: <577199.patch.fcd68e926bdb@nixpkgs.nixlore.dev>
In-Reply-To: <577199@nixpkgs.nixlore.dev>
References: <577199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577199/commits/fcd68e926bdb866a2400303dc17e129bd0750a83
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/dllist/default.nix         | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/dllist/default.nix

diff --git a/pkgs/development/python-modules/dllist/default.nix b/pkgs/development/python-modules/dllist/default.nix
new file mode 100644
index 000000000000..69485f53d08a
--- /dev/null
+++ b/pkgs/development/python-modules/dllist/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dllist";
+  version = "2.0.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "WardBrian";
+    repo = "dllist";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jCAxL7jfF3ty+3PwOFQgXCXmRWDcXZ9sXUJg0EmTEGI=";
+  };
+
+  build-system = [ setuptools ];
+
+  # test_euler is skipped: it needs the test extension in test/test_éxt, which isn't built.
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "dllist" ];
+
+  meta = {
+    description = "List the shared libraries loaded by the current process";
+    homepage = "https://github.com/WardBrian/dllist";
+    changelog = "https://github.com/WardBrian/dllist/blob/${finalAttrs.src.tag}/CHANGES.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ connorbaker ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c95685d0173..8f7442d7e2f4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5056,6 +5056,8 @@ self: super: with self; {
 
   dlinfo = callPackage ../development/python-modules/dlinfo { };
 
+  dllist = callPackage ../development/python-modules/dllist { };
+
   dllogger = callPackage ../development/python-modules/dllogger { };
 
   dlms-cosem = callPackage ../development/python-modules/dlms-cosem { };
