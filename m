From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.camtrap-package: init 0.1.10
Date: Wed, 11 Mar 2026 22:24:03 +0000
Message-ID: <499057.patch.56939961ec35@nixpkgs.nixlore.dev>
In-Reply-To: <499057@nixpkgs.nixlore.dev>
References: <499057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499057/commits/56939961ec35d2f500be5a3dcd331800edae109f
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../camtrap-package/default.nix               | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/camtrap-package/default.nix

diff --git a/pkgs/development/python-modules/camtrap-package/default.nix b/pkgs/development/python-modules/camtrap-package/default.nix
new file mode 100644
index 000000000000..6b8f949eff6d
--- /dev/null
+++ b/pkgs/development/python-modules/camtrap-package/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  hatchling,
+  hatch-vcs,
+  frictionless,
+  jsonschema,
+  numpy,
+  pandas,
+  polars,
+  pyarrow,
+  pyyaml,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "camtrap-package";
+  version = "0.1.10";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "oscf";
+    repo = "camtrap-package";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Zx6S4TAxDWaGty8eHT7+QKlp5Yco7aLpNW8vDTWPTMo=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+    frictionless
+    jsonschema
+    numpy
+    pandas
+    polars
+    pyarrow
+    pyyaml
+  ];
+
+  meta = {
+    description = "Toolkit for creating and managing standardized camera trap data packages";
+    homepage = "https://gitlab.com/oscf/camtrap-package";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e8cc43456a6b..02476e5757f0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2448,6 +2448,8 @@ self: super: with self; {
 
   camelot = callPackage ../development/python-modules/camelot { };
 
+  camtrap-package = callPackage ../development/python-modules/camtrap-package { };
+
   can-isotp = callPackage ../development/python-modules/can-isotp { };
 
   canals = callPackage ../development/python-modules/canals { };
