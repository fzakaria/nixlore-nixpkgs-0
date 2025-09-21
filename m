From: =?utf-8?q?Mladen_Brankovi=C4=87?= <root@brankovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyperglot: init at 0.7.3
Date: Sun, 21 Sep 2025 00:14:30 +0000
Message-ID: <444808.patch.370e97de6cd5@nixpkgs.nixlore.dev>
In-Reply-To: <444808@nixpkgs.nixlore.dev>
References: <444808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444808/commits/370e97de6cd51a308de8827cd74e269e0c3af600
X-GitHub-Login: imatpot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hyperglot/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/hyperglot/default.nix

diff --git a/pkgs/development/python-modules/hyperglot/default.nix b/pkgs/development/python-modules/hyperglot/default.nix
new file mode 100644
index 000000000000..1722f06a28ce
--- /dev/null
+++ b/pkgs/development/python-modules/hyperglot/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  nix-update-script,
+  fetchPypi,
+  buildPythonApplication,
+  setuptools,
+  click,
+  fonttools,
+  uharfbuzz,
+  pyyaml,
+  colorlog,
+}:
+buildPythonApplication rec {
+  pname = "hyperglot";
+  version = "0.7.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Pd9Yxmv9a1T2xV03q2U1m1laHE3WifHwmnGBfTTCSxM=";
+  };
+
+  dependencies = [
+    click
+    fonttools
+    uharfbuzz
+    pyyaml
+    colorlog
+  ];
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "hyperglot" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Database and tools for detecting language support in fonts";
+    homepage = "https://hyperglot.rosettatype.com";
+    changelog = "https://github.com/rosettatype/hyperglot/blob/${version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ imatpot ];
+    mainProgram = "hyperglot";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f7d72bf5914..b50a7f879110 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11341,6 +11341,8 @@ with pkgs;
 
   hyperion-ng = libsForQt5.callPackage ../applications/video/hyperion-ng { };
 
+  hyperglot = with python3Packages; toPythonApplication hyperglot;
+
   jackline = callPackage ../applications/networking/instant-messengers/jackline {
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 44fef07a0ef2..c96ff21556da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6884,6 +6884,8 @@ self: super: with self; {
 
   hyperframe = callPackage ../development/python-modules/hyperframe { };
 
+  hyperglot = callPackage ../development/python-modules/hyperglot { };
+
   hyperion-py = callPackage ../development/python-modules/hyperion-py { };
 
   hyperlink = callPackage ../development/python-modules/hyperlink { };
