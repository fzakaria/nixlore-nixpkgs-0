From: "Daniel Fahey" <daniel.fahey@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.uwotm8: init at 0.1.6
Date: Tue, 13 Jan 2026 12:14:12 +0000
Message-ID: <479656.patch.548f500ea8a9@nixpkgs.nixlore.dev>
In-Reply-To: <479656@nixpkgs.nixlore.dev>
References: <479656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479656/commits/548f500ea8a9d178ba6428b53c38d0bf5875e5ed
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/uwotm8/default.nix         | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/uwotm8/default.nix

diff --git a/pkgs/development/python-modules/uwotm8/default.nix b/pkgs/development/python-modules/uwotm8/default.nix
new file mode 100644
index 000000000000..2987047ae2fc
--- /dev/null
+++ b/pkgs/development/python-modules/uwotm8/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+  poetry-dynamic-versioning,
+
+  # dependencies
+  breame,
+
+  # tests
+  pytestCheckHook,
+  versionCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "uwotm8";
+  version = "0.1.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "i-dot-ai";
+    repo = "uwotm8";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6kbdsx3ZywuHaQUEYnj/Z4DWsu1VdAGOhf1emFh4tZk=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
+  '';
+
+  build-system = [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
+
+  dependencies = [
+    breame
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    versionCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "uwotm8"
+  ];
+
+  meta = {
+    description = "Tool for converting American English to British English in text and code files";
+    homepage = "https://github.com/i-dot-ai/uwotm8";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ daniel-fahey ];
+    mainProgram = "uwotm8";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1180f8ef7cf6..16d853fcc1bf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20222,6 +20222,8 @@ self: super: with self; {
 
   uvloop = callPackage ../development/python-modules/uvloop { };
 
+  uwotm8 = callPackage ../development/python-modules/uwotm8 { };
+
   uwsgi-chunked = callPackage ../development/python-modules/uwsgi-chunked { };
 
   uxsim = callPackage ../development/python-modules/uxsim { };
