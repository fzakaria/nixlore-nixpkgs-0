From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.hatch-gettext: init at 1.1.1
Date: Mon, 23 Mar 2026 20:20:54 +0000
Message-ID: <502798.patch.a22d8c083727@nixpkgs.nixlore.dev>
In-Reply-To: <502798@nixpkgs.nixlore.dev>
References: <502798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502798/commits/a22d8c08372724a11d50aee8c16399b3a466e84f
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hatch-gettext/default.nix  | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/hatch-gettext/default.nix

diff --git a/pkgs/development/python-modules/hatch-gettext/default.nix b/pkgs/development/python-modules/hatch-gettext/default.nix
new file mode 100644
index 000000000000..743cdbaf3f63
--- /dev/null
+++ b/pkgs/development/python-modules/hatch-gettext/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  # Build system
+  hatchling,
+  # Dependencies
+  rich,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hatch-gettext";
+  version = "1.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "damonlynch";
+    repo = "hatch-gettext";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hdYwDKRzv3iRoKUtPssOL2t4iPPsK+wlSydbMOeFyUs=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    rich
+  ];
+
+  pythonImportsCheck = [
+    "hatch_gettext"
+  ];
+
+  meta = {
+    description = "Hatch build hook plugin for GNU gettext";
+    homepage = "https://github.com/damonlynch/hatch-gettext";
+    changelog = "https://github.com/damonlynch/hatch-gettext/blob/${finalAttrs.src.tag}/CHANGES.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ philipdb ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a73527003b30..4d8ed8f5a8ff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6928,6 +6928,8 @@ self: super: with self; {
 
   hatch-fancy-pypi-readme = callPackage ../development/python-modules/hatch-fancy-pypi-readme { };
 
+  hatch-gettext = callPackage ../development/python-modules/hatch-gettext { };
+
   hatch-jupyter-builder = callPackage ../development/python-modules/hatch-jupyter-builder { };
 
   hatch-min-requirements = callPackage ../development/python-modules/hatch-min-requirements { };
