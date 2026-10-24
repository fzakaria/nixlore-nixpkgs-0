From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.memoization: init at 0.4.0
Date: Sat, 24 Oct 2026 10:00:29 +0000
Message-ID: <578240.patch.c0995b20000c@nixpkgs.nixlore.dev>
In-Reply-To: <578240@nixpkgs.nixlore.dev>
References: <578240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578240/commits/c0995b20000cdc3ac753899b52986995f362c87f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/memoization/default.nix    | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/memoization/default.nix

diff --git a/pkgs/development/python-modules/memoization/default.nix b/pkgs/development/python-modules/memoization/default.nix
new file mode 100644
index 000000000000..507017128c09
--- /dev/null
+++ b/pkgs/development/python-modules/memoization/default.nix
@@ -0,0 +1,41 @@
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
+  pname = "memoization";
+  version = "0.4.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lonelyenvoy";
+    repo = "python-memoization";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pVqaeXdlVstF36YogRJxvxS6WnFLajKzRajaWFn+Hw8=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "memoization" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  enabledTestPaths = [ "test.py" ];
+
+  meta = {
+    description = "Powerful caching library for Python, with TTL support and multiple algorithm options";
+    homepage = "https://github.com/lonelyenvoy/python-memoization";
+    changelog = "https://github.com/lonelyenvoy/python-memoization/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3c5ababd40d5..0a0aa5d1f7bd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10783,6 +10783,8 @@ self: super: with self; {
 
   memestra = callPackage ../development/python-modules/memestra { };
 
+  memoization = callPackage ../development/python-modules/memoization { };
+
   memory-allocator = callPackage ../development/python-modules/memory-allocator { };
 
   memory-profiler = callPackage ../development/python-modules/memory-profiler { };
