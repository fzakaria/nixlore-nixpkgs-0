From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] python3Packages.la-panic: init at 0.5.0
Date: Mon, 13 Oct 2025 03:47:52 +0000
Message-ID: <451546.patch.5a361fb49542@nixpkgs.nixlore.dev>
In-Reply-To: <451546@nixpkgs.nixlore.dev>
References: <451546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451546/commits/5a361fb495423f0de9aaff428edc4f3d5085da86
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/la-panic/default.nix       | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/la-panic/default.nix

diff --git a/pkgs/development/python-modules/la-panic/default.nix b/pkgs/development/python-modules/la-panic/default.nix
new file mode 100644
index 000000000000..9d2600623823
--- /dev/null
+++ b/pkgs/development/python-modules/la-panic/default.nix
@@ -0,0 +1,46 @@
+{
+  buildPythonPackage,
+  cached-property,
+  click,
+  coloredlogs,
+  fetchFromGitLab,
+  lib,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "la-panic";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "yanivhasbanidev";
+    repo = "la_panic";
+    tag = version;
+    hash = "sha256-V9VUSp5uvj4jR3oVHdRjvnNDGB1a5bi8elu/ry4jq00=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cached-property
+    click
+    coloredlogs
+  ];
+
+  pythonImportsCheck = [ "la_panic" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://gitlab.com/yanivhasbanidev/la_panic/-/tags/${src.tag}";
+    description = "AppleOS Kernel Panic Parser";
+    homepage = "https://gitlab.com/yanivhasbanidev/la_panic";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "la_panic";
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3b2591b82997..65b9e201129b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7954,6 +7954,8 @@ self: super: with self; {
 
   l18n = callPackage ../development/python-modules/l18n { };
 
+  la-panic = callPackage ../development/python-modules/la-panic { };
+
   labelbox = callPackage ../development/python-modules/labelbox { };
 
   labgrid = callPackage ../development/python-modules/labgrid { };
