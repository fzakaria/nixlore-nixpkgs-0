From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.hatch-argparse-manpage: init at 1.0.1
Date: Mon, 23 Mar 2026 20:20:53 +0000
Message-ID: <502798.patch.d0b4c9692d7c@nixpkgs.nixlore.dev>
In-Reply-To: <502798@nixpkgs.nixlore.dev>
References: <502798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502798/commits/d0b4c9692d7c42fee9144388332fc84c7dfd3fa8
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hatch-argparse-manpage/default.nix        | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/hatch-argparse-manpage/default.nix

diff --git a/pkgs/development/python-modules/hatch-argparse-manpage/default.nix b/pkgs/development/python-modules/hatch-argparse-manpage/default.nix
new file mode 100644
index 000000000000..a0efb0bac9f6
--- /dev/null
+++ b/pkgs/development/python-modules/hatch-argparse-manpage/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  # Build system
+  hatchling,
+  # Dependencies
+  argparse-manpage,
+  rich,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hatch-argparse-manpage";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "damonlynch";
+    repo = "hatch-argparse-manpage";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wkMLbbOkIRO83byUTJRYAS7uTYc2weL/viH1fI8xYh0=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    argparse-manpage
+    rich
+  ];
+
+  pythonImportsCheck = [
+    "hatch_argparse_manpage"
+  ];
+
+  meta = {
+    description = "Hatch build hook plugin to automatically generate manual pages";
+    homepage = "https://github.com/damonlynch/hatch-argparse-manpage";
+    changelog = "https://github.com/damonlynch/hatch-argparse-manpage/blob/${finalAttrs.src.tag}/CHANGES.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ philipdb ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9d4502297be8..a73527003b30 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6912,6 +6912,8 @@ self: super: with self; {
 
   hatch = callPackage ../development/python-modules/hatch/default.nix { };
 
+  hatch-argparse-manpage = callPackage ../development/python-modules/hatch-argparse-manpage { };
+
   hatch-autorun = callPackage ../development/python-modules/hatch-autorun { };
 
   hatch-babel = callPackage ../development/python-modules/hatch-babel { };
