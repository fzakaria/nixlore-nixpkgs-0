From: "NullString1" <kernd2005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] litecli: init at 1.17.1
Date: Sat, 23 Aug 2025 20:10:41 +0000
Message-ID: <436279.patch.543ad25765ab@nixpkgs.nixlore.dev>
In-Reply-To: <436279@nixpkgs.nixlore.dev>
References: <436279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436279/commits/543ad25765abee49459328231b6f09bd03b57457
X-GitHub-Login: NullString1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/litecli/default.nix        | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/litecli/default.nix

diff --git a/pkgs/development/python-modules/litecli/default.nix b/pkgs/development/python-modules/litecli/default.nix
new file mode 100644
index 000000000000..b271b24c4a7f
--- /dev/null
+++ b/pkgs/development/python-modules/litecli/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  click,
+  pygments,
+  prompt-toolkit,
+  sqlparse,
+  configobj,
+  cli-helpers,
+}:
+
+buildPythonPackage rec {
+  pname = "litecli";
+  version = "1.17.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dbcli";
+    repo = "litecli";
+    tag = "v${version}";
+    hash = "sha256-YSPNtDL5rNgRh5lJBKfL1jjWemlmf3eesBMSLyJVRLY=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    click
+    pygments
+    prompt-toolkit
+    sqlparse
+    configobj
+    cli-helpers
+  ];
+
+  doCheck = true;
+
+  pythonImportsCheck = [
+    "litecli"
+  ];
+
+  meta = {
+    description = "CLI for SQLite Databases with auto-completion and syntax highlighting";
+    homepage = "https://github.com/dbcli/litecli";
+    changelog = "https://github.com/dbcli/litecli/releases/tag/v${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ nullstring1 ];
+    mainProgram = "litecli";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3f6286fd59ea..2a83631d85df 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8870,6 +8870,8 @@ self: super: with self; {
 
   lit = callPackage ../development/python-modules/lit { };
 
+  litecli = callPackage ../development/python-modules/litecli { };
+
   litellm = callPackage ../development/python-modules/litellm { };
 
   litemapy = callPackage ../development/python-modules/litemapy { };
