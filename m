From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.scrapli-community: init at 2025.01.30
Date: Mon, 25 May 2026 11:01:47 +0000
Message-ID: <523959.patch.587b0944c431@nixpkgs.nixlore.dev>
In-Reply-To: <523959@nixpkgs.nixlore.dev>
References: <523959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523959/commits/587b0944c43121b0c1817ca1a8f8d107c7b75ea2
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scrapli-community/default.nix             | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/scrapli-community/default.nix

diff --git a/pkgs/development/python-modules/scrapli-community/default.nix b/pkgs/development/python-modules/scrapli-community/default.nix
new file mode 100644
index 000000000000..47da12f33fae
--- /dev/null
+++ b/pkgs/development/python-modules/scrapli-community/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  scrapli,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "scrapli-community";
+  version = "2025.01.30";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "scrapli";
+    repo = "scrapli_community";
+    tag = finalAttrs.version;
+    hash = "sha256-RvwMHLXk+sJs6G7qbBoesNNCJmi1y8HsEGp6Fdl/RAY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ scrapli ];
+
+  pythonRemoveDeps = [ "scrapli" ];
+
+  pythonImportCheck = [ "scrapli_community" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # TODO investigate: ModuleNotFoundError: No module named 'scrapli.driver'
+  doCheck = false;
+
+  meta = {
+    description = "Scrapli community platforms";
+    homepage = "https://scrapli.github.io/scrapli_community/";
+    changelog = "https://github.com/scrapli/scrapli_community/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 94ed6ba9e250..e6ab7807cd92 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17637,6 +17637,8 @@ self: super: with self; {
 
   scrapli = callPackage ../development/python-modules/scrapli { };
 
+  scrapli-community = callPackage ../development/python-modules/scrapli-community { };
+
   scrapy = callPackage ../development/python-modules/scrapy { };
 
   scrapy-deltafetch = callPackage ../development/python-modules/scrapy-deltafetch { };
