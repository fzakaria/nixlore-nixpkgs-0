From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.bahttext: init at 1.0.2-unstable-2020-05-31
Date: Thu, 13 Aug 2026 16:56:28 +0000
Message-ID: <552348.patch.367e542a5e50@nixpkgs.nixlore.dev>
In-Reply-To: <552348@nixpkgs.nixlore.dev>
References: <552348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552348/commits/367e542a5e507996800c7ce9d1c1637a738b9733
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thai Baht number-to-text helper used by formulas BAHTTEXT.
No release tags; track master with unstableGitUpdater.

Assisted-by: Grok Build (xAI Grok 4.6)
---
 .../python-modules/bahttext/default.nix       | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/bahttext/default.nix

diff --git a/pkgs/development/python-modules/bahttext/default.nix b/pkgs/development/python-modules/bahttext/default.nix
new file mode 100644
index 000000000000..5f8500900ada
--- /dev/null
+++ b/pkgs/development/python-modules/bahttext/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  unittestCheckHook,
+  unstableGitUpdater,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "bahttext";
+  version = "1.0.2-unstable-2020-05-31";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sekz";
+    repo = "bahttext";
+    rev = "5dc3a6e9056a81cefb199c49ca69f9a7a9fa835b";
+    hash = "sha256-q/z64c5Nqq0PbUGBzyODQchTs2bV9ksujCMLB8ZCB/Y=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  pythonImportsCheck = [ "bahttext" ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Convert currency numbers to Thai Baht text";
+    homepage = "https://github.com/sekz/bahttext";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.lucasew ];
+    teams = [ lib.teams.ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed8bc8d44391..8b1b69f8b413 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2153,6 +2153,8 @@ self: super: with self; {
 
   bagit = callPackage ../development/python-modules/bagit { };
 
+  bahttext = callPackage ../development/python-modules/bahttext { };
+
   baidu-aip = callPackage ../development/python-modules/baidu-aip { };
 
   baize = callPackage ../development/python-modules/baize { };
