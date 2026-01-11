From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python313Packages.recontrack: init at 0.1.0-unstable-2025-07-16
Date: Sun, 11 Jan 2026 21:54:53 +0000
Message-ID: <479162.patch.f6db30c1c44b@nixpkgs.nixlore.dev>
In-Reply-To: <479162@nixpkgs.nixlore.dev>
References: <479162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479162/commits/f6db30c1c44b6a8f1585fbe60c763d941f35c190
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to sniff out tracking codes from websites by analyzing their
HTML and embedded scripts

https://github.com/reconurge/recontrack
---
 .../python-modules/recontrack/default.nix     | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/recontrack/default.nix

diff --git a/pkgs/development/python-modules/recontrack/default.nix b/pkgs/development/python-modules/recontrack/default.nix
new file mode 100644
index 000000000000..82343446d287
--- /dev/null
+++ b/pkgs/development/python-modules/recontrack/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  beautifulsoup4,
+  buildPythonPackage,
+  fetchFromGitHub,
+  requests,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "recontrack";
+  version = "0.1.0-unstable-2025-07-16";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "reconurge";
+    repo = "recontrack";
+    # https://github.com/reconurge/recontrack/issues/1
+    rev = "07b3e027d3182d2b03a5b638652bbf7e3dd33714";
+    hash = "sha256-MQGbMZc8YgJbVKRzbtz4nfaAztV8mk1k/2CA3ZU2yRM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    beautifulsoup4
+    requests
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "recontrack" ];
+
+  meta = {
+    description = "Module to sniff out tracking codes from websites by analyzing their HTML and embedded scripts";
+    homepage = "https://github.com/reconurge/recontrack";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b3aa7327b183..92ea475fce6e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16959,6 +16959,8 @@ self: super: with self; {
 
   reconplogger = callPackage ../development/python-modules/reconplogger { };
 
+  recontrack = callPackage ../development/python-modules/recontrack { };
+
   recordlinkage = callPackage ../development/python-modules/recordlinkage { };
 
   rectangle-packer = callPackage ../development/python-modules/rectangle-packer { };
