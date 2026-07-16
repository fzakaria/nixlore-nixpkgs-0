From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.fasttransform: init at 0.0.2
Date: Thu, 16 Jul 2026 21:27:47 +0000
Message-ID: <542716.patch.391c0a2c09d0@nixpkgs.nixlore.dev>
In-Reply-To: <542716@nixpkgs.nixlore.dev>
References: <542716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542716/commits/391c0a2c09d0c8ae945287689e984a607c77e71f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fasttransform/default.nix  | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/fasttransform/default.nix

diff --git a/pkgs/development/python-modules/fasttransform/default.nix b/pkgs/development/python-modules/fasttransform/default.nix
new file mode 100644
index 000000000000..fb173c6beaa9
--- /dev/null
+++ b/pkgs/development/python-modules/fasttransform/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  fastcore,
+  numpy,
+  plum-dispatch,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fasttransform";
+  version = "0.0.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "AnswerDotAI";
+    repo = "fasttransform";
+    tag = finalAttrs.version;
+    hash = "sha256-d41645xOXkFv4rjFBfOXepYHGbYiCbHN2O30aePVVxM=";
+  };
+
+  # pkg_resources used to come with setuptools but was removed
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail \
+        "from pkg_resources import parse_version" \
+        "from packaging.version import parse as parse_version"
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    fastcore
+    numpy
+    plum-dispatch
+  ];
+
+  pythonImportsCheck = [ "fasttransform" ];
+
+  # No tests
+  doCheck = false;
+
+  meta = {
+    description = "Main building block of data pipelines in fastai";
+    homepage = "https://github.com/AnswerDotAI/fasttransform";
+    changelog = "https://github.com/AnswerDotAI/fasttransform/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b53b02eb570..5f9ae6fc14f0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5900,6 +5900,8 @@ self: super: with self; {
 
   fasttext = callPackage ../development/python-modules/fasttext { };
 
+  fasttransform = callPackage ../development/python-modules/fasttransform { };
+
   fastuuid = callPackage ../development/python-modules/fastuuid { };
 
   faust-cchardet = callPackage ../development/python-modules/faust-cchardet { };
