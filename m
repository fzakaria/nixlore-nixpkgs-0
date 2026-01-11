From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python313Packages.reconspread: init at 0.1.0-unstable-2025-07-27
Date: Sun, 11 Jan 2026 21:54:55 +0000
Message-ID: <479162.patch.e9438ba72695@nixpkgs.nixlore.dev>
In-Reply-To: <479162@nixpkgs.nixlore.dev>
References: <479162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479162/commits/e9438ba7269527969c545eece862121e368b9ccf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to extract links

https://github.com/reconurge/reconspread
---
 .../python-modules/reconspread/default.nix    | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/reconspread/default.nix

diff --git a/pkgs/development/python-modules/reconspread/default.nix b/pkgs/development/python-modules/reconspread/default.nix
new file mode 100644
index 000000000000..2b49aa67a4a5
--- /dev/null
+++ b/pkgs/development/python-modules/reconspread/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  beautifulsoup4,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lxml,
+  requests,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "reconspread";
+  version = "0.1.0-unstable-2025-07-27";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "reconurge";
+    repo = "reconspread";
+    # https://github.com/reconurge/reconspread/issues/1
+    rev = "118f8fb7a0d4e6e5ec2d78999f89ce168aa8429a";
+    hash = "sha256-7lsCuSmUwz/PfgWmy2vIyMcjxuRz7Lb0TM1Ax9BJruU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    beautifulsoup4
+    lxml
+    requests
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "reconspread" ];
+
+  meta = {
+    description = "Module to extract links";
+    homepage = "https://github.com/reconurge/reconspread";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 779e8c989f55..1008f4c3fe83 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16961,6 +16961,8 @@ self: super: with self; {
 
   reconplogger = callPackage ../development/python-modules/reconplogger { };
 
+  reconspread = callPackage ../development/python-modules/reconspread { };
+
   recontrack = callPackage ../development/python-modules/recontrack { };
 
   recordlinkage = callPackage ../development/python-modules/recordlinkage { };
