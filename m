From: "Sean Behan" <codebam@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.freesimplegui: init at 5.2.0.post1
Date: Thu, 06 Nov 2025 10:08:28 +0000
Message-ID: <459102.patch.df0f5b2d6336@nixpkgs.nixlore.dev>
In-Reply-To: <459102@nixpkgs.nixlore.dev>
References: <459102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459102/commits/df0f5b2d63360dbfee693ebd08bc27478e6b84e0
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/freesimplegui/default.nix  | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/freesimplegui/default.nix

diff --git a/pkgs/development/python-modules/freesimplegui/default.nix b/pkgs/development/python-modules/freesimplegui/default.nix
new file mode 100644
index 000000000000..44f2cbbbeeb1
--- /dev/null
+++ b/pkgs/development/python-modules/freesimplegui/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
+  tkinter,
+}:
+
+buildPythonPackage rec {
+  pname = "freesimplegui";
+  version = "5.2.0.post1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.4";
+
+  src = fetchFromGitHub {
+    owner = "spyoungtech";
+    repo = "FreeSimpleGUI";
+    tag = "v${version}";
+    hash = "sha256-QR/+LbeELg1Yk0GtWbvQAq48hI086SqOIIXYkMgnVZ4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    tkinter
+  ];
+
+  pythonImportsCheck = [ "FreeSimpleGUI" ];
+
+  meta = with lib; {
+    description = "GUI library for Python";
+    homepage = "https://freesimplegui.readthedocs.io";
+    changelog = "https://github.com/spyoungtech/FreeSimpleGUI/releases";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ codebam ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3eef16dbee78..215a53c63747 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5617,6 +5617,8 @@ self: super: with self; {
 
   freesasa = callPackage ../development/python-modules/freesasa { inherit (pkgs) freesasa; };
 
+  freesimplegui = callPackage ../development/python-modules/freesimplegui { };
+
   freesms = callPackage ../development/python-modules/freesms { };
 
   freetype-py = callPackage ../development/python-modules/freetype-py { };
