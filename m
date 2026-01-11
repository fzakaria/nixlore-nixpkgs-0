From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python313Packages.reconcrawl: init at 0.1.0-unstable-2025-07-16
Date: Sun, 11 Jan 2026 21:54:54 +0000
Message-ID: <479162.patch.ac3c15a247cb@nixpkgs.nixlore.dev>
In-Reply-To: <479162@nixpkgs.nixlore.dev>
References: <479162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479162/commits/ac3c15a247cbbf9fc84b7ed5a4d695ae002c2add
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to crawl out emails and phone numbers

https://github.com/reconurge/reconcrawl
---
 .../python-modules/reconcrawl/default.nix     | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/reconcrawl/default.nix

diff --git a/pkgs/development/python-modules/reconcrawl/default.nix b/pkgs/development/python-modules/reconcrawl/default.nix
new file mode 100644
index 000000000000..4181f3bf2a65
--- /dev/null
+++ b/pkgs/development/python-modules/reconcrawl/default.nix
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
+  pname = "reconcrawl";
+  version = "0.1.0-unstable-2025-07-16";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "reconurge";
+    repo = "reconcrawl";
+    # https://github.com/reconurge/reconcrawl/issues/1
+    rev = "7333d1de13711be28eb01aed58e34a89c58f489b";
+    hash = "sha256-NFCA9fEFnhg+2Edv6AM3e6uWBWBhqrjdroLKu0/g+zg=";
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
+  pythonImportsCheck = [ "reconcrawl" ];
+
+  meta = {
+    description = "Module to crawl out emails and phone numbers";
+    homepage = "https://github.com/reconurge/reconcrawl";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 92ea475fce6e..779e8c989f55 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16957,6 +16957,8 @@ self: super: with self; {
 
   recommonmark = callPackage ../development/python-modules/recommonmark { };
 
+  reconcrawl = callPackage ../development/python-modules/reconcrawl { };
+
   reconplogger = callPackage ../development/python-modules/reconplogger { };
 
   recontrack = callPackage ../development/python-modules/recontrack { };
