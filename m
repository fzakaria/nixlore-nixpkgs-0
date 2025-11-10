From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.timed-threads: init at 2.0.0
Date: Mon, 10 Nov 2025 20:51:17 +0000
Message-ID: <460470.patch.ed62a3546d44@nixpkgs.nixlore.dev>
In-Reply-To: <460470@nixpkgs.nixlore.dev>
References: <460470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460470/commits/ed62a3546d44d1112aacdfae58883c550ee6fcb9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/timed-threads/default.nix  | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/timed-threads/default.nix

diff --git a/pkgs/development/python-modules/timed-threads/default.nix b/pkgs/development/python-modules/timed-threads/default.nix
new file mode 100644
index 000000000000..c3dd58b3528f
--- /dev/null
+++ b/pkgs/development/python-modules/timed-threads/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "timed-threads";
+  version = "2.0.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Mathics3";
+    repo = "python-timed-threads";
+    tag = finalAttrs.version;
+    hash = "sha256-1xWGN0p3g1ozWktSo995x7lcKHYIh4PWiXeE1wCtVBg=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "timed_threads" ];
+
+  meta = {
+    description = "Timeout control for Python threads and code blocks";
+    homepage = "https://github.com/Mathics3/python-timed-threads";
+    changelog = "https://github.com/Mathics3/python-timed-threads/blob/${finalAttrs.src.tag}/CHANGES.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a4f3916addb0..14e9a1f9cc9a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20795,6 +20795,8 @@ self: super: with self; {
 
   timecop = callPackage ../development/python-modules/timecop { };
 
+  timed-threads = callPackage ../development/python-modules/timed-threads { };
+
   timelength = callPackage ../development/python-modules/timelength { };
 
   timelib = callPackage ../development/python-modules/timelib { };
