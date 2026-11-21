From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3Packages.jinxed: init at 2.1.0
Date: Sat, 21 Nov 2026 22:08:26 +0000
Message-ID: <591501.patch.fabfdb0d6844@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/fabfdb0d6844464a9cdbcb04341f6035a8631148
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New dependency for blessed.
---
 .../python-modules/jinxed/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/jinxed/default.nix

diff --git a/pkgs/development/python-modules/jinxed/default.nix b/pkgs/development/python-modules/jinxed/default.nix
new file mode 100644
index 000000000000..8ada1e1d3e93
--- /dev/null
+++ b/pkgs/development/python-modules/jinxed/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  blessed,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "jinxed";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Rockhopper-Technologies";
+    repo = "jinxed";
+    tag = finalAttrs.version;
+    hash = "sha256-XnyB5gkTEBsfF7Spz6M0lDSiSL56krD8d3J5r2r4Gf0=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "jinxed" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Jinxed Terminal Library";
+    homepage = "https://github.com/Rockhopper-Technologies/jinxed";
+    changelog = "https://github.com/Rockhopper-Technologies/jinxed/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      mit
+      mpl20
+    ];
+    inherit (blessed.meta) maintainers;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b1fc2fee4b3e..456e86f88542 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8964,6 +8964,8 @@ self: super: with self; {
 
   jinja2-time = callPackage ../development/python-modules/jinja2-time { };
 
+  jinxed = callPackage ../development/python-modules/jinxed { };
+
   jira = callPackage ../development/python-modules/jira { };
 
   jishaku = callPackage ../development/python-modules/jishaku { };
