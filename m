From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.pylookyloo: init at 1.39.1
Date: Thu, 28 May 2026 20:07:09 +0000
Message-ID: <525330.patch.87e802b6d8ef@nixpkgs.nixlore.dev>
In-Reply-To: <525330@nixpkgs.nixlore.dev>
References: <525330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525330/commits/87e802b6d8ef50bd06b305a1afc121ba1f8f9bbf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python CLI and module for Lookyloo

https://github.com/Lookyloo/PyLookyloo
---
 .../python-modules/pylookyloo/default.nix     | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/pylookyloo/default.nix

diff --git a/pkgs/development/python-modules/pylookyloo/default.nix b/pkgs/development/python-modules/pylookyloo/default.nix
new file mode 100644
index 000000000000..f3f2a37b478d
--- /dev/null
+++ b/pkgs/development/python-modules/pylookyloo/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  lookyloo-models,
+  pydantic,
+  requests,
+  urllib3,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pylookyloo";
+  version = "1.39.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Lookyloo";
+    repo = "PyLookyloo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3bdVc2OvYJ9gH44PuTKPLg9e3psyBKqRs0jzrBYwRas=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    lookyloo-models
+    pydantic
+    requests
+    urllib3
+  ];
+
+  # Tests are outdated
+  doCheck = false;
+
+  pythonImportsCheck = [ "pylookyloo" ];
+
+  meta = {
+    description = "Python CLI and module for Lookyloo";
+    homepage = "https://github.com/Lookyloo/PyLookyloo";
+    changelog = "https://github.com/Lookyloo/PyLookyloo/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      bsd3
+      gpl2Plus
+    ];
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "lookyloo";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 981690e3b778..27d9c6d5db61 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14417,6 +14417,8 @@ self: super: with self; {
 
   pyloggermanager = callPackage ../development/python-modules/pyloggermanager { };
 
+  pylookyloo = callPackage ../development/python-modules/pylookyloo { };
+
   pylpsd = callPackage ../development/python-modules/pylpsd { };
 
   pylru = callPackage ../development/python-modules/pylru { };
