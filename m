From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] python3Packages.gramps-gedcom7: init at 0.4.1
Date: Thu, 24 Sep 2026 10:48:22 +0000
Message-ID: <566475.patch.521a99fe3c62@nixpkgs.nixlore.dev>
In-Reply-To: <566475@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475/commits/521a99fe3c62221015d8203ba5d0c5d7ae1b676b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/DavidMStraub/gramps-gedcom7
---
 .../python-modules/gramps-gedcom7/default.nix | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/gramps-gedcom7/default.nix

diff --git a/pkgs/development/python-modules/gramps-gedcom7/default.nix b/pkgs/development/python-modules/gramps-gedcom7/default.nix
new file mode 100644
index 000000000000..4ea613b0764b
--- /dev/null
+++ b/pkgs/development/python-modules/gramps-gedcom7/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  click,
+  gedcom7,
+  gobject-introspection,
+  gramps,
+  gtk3,
+  pytestCheckHook,
+  setuptools-scm,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "gramps-gedcom7";
+  version = "0.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DavidMStraub";
+    repo = "gramps-gedcom7";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9o/1J6sDSJ/Db3ncaXfb8FSZ87yRYJUWTHxCRML5yh4=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    click
+    gedcom7
+    gramps
+  ];
+
+  nativeCheckInputs = [
+    gobject-introspection
+    gtk3
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Wrong MIME type detected for .1 file extension
+    "test_media_with_an_unknown_type_is_given_one_and_reported"
+  ];
+
+  # https://github.com/NixOS/nixpkgs/issues/149812
+  # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection
+  strictDeps = false;
+
+  pythonImportsCheck = [ "gramps_gedcom7" ];
+
+  meta = {
+    description = "GEDCOM 7 support for Gramps";
+    homepage = "https://github.com/DavidMStraub/gramps-gedcom7";
+    changelog = "https://github.com/DavidMStraub/gramps-gedcom7/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anthonyroussel ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 92711f5a44e6..7f8c1f546dc2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7332,6 +7332,8 @@ self: super: with self; {
 
   gramps = callPackage ../development/python-modules/gramps { };
 
+  gramps-gedcom7 = callPackage ../development/python-modules/gramps-gedcom7 { };
+
   grandalf = callPackage ../development/python-modules/grandalf { };
 
   granian = callPackage ../development/python-modules/granian { };
