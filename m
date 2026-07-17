From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.excelrd: init at 3.0.0
Date: Fri, 17 Jul 2026 10:48:36 +0000
Message-ID: <542909.patch.772ff1abf95a@nixpkgs.nixlore.dev>
In-Reply-To: <542909@nixpkgs.nixlore.dev>
References: <542909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542909/commits/772ff1abf95ac1a4fe101870d13184af31a9ef45
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode <opencode/deepseek-v4-flash-free>
---
 .../python-modules/excelrd/default.nix        | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/excelrd/default.nix

diff --git a/pkgs/development/python-modules/excelrd/default.nix b/pkgs/development/python-modules/excelrd/default.nix
new file mode 100644
index 000000000000..2803cb42fb94
--- /dev/null
+++ b/pkgs/development/python-modules/excelrd/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "excelrd";
+  version = "3.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "thombashi";
+    repo = "excelrd";
+    tag = "v${version}";
+    hash = "sha256-PqAzijzNzejyNoIVHKx0NUHwt6KRMIcRrNCvSimxBlQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  # excelrd has no required runtime dependencies
+
+  pythonImportsCheck = [ "excelrd" ];
+
+  meta = {
+    description = "Fork of xlrd with support for .xlsb files";
+    homepage = "https://github.com/thombashi/excelrd";
+    changelog = "https://github.com/thombashi/excelrd/releases/tag/v${version}";
+    license = lib.licenses.bsdOriginal;
+    maintainers = with lib.maintainers; [ yajo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f8d64855e162..61c0d4a6e281 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5891,6 +5891,8 @@ self: super: with self; {
     inherit (pkgs) example-robot-data;
   };
 
+  excelrd = callPackage ../development/python-modules/excelrd { };
+
   exceptiongroup = callPackage ../development/python-modules/exceptiongroup { };
 
   exchangelib = callPackage ../development/python-modules/exchangelib { };
