From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pyaskalono: init at 0.2.0
Date: Fri, 26 Dec 2025 11:16:48 +0000
Message-ID: <474309.patch.e578418f6933@nixpkgs.nixlore.dev>
In-Reply-To: <474309@nixpkgs.nixlore.dev>
References: <474309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474309/commits/e578418f693389e9e43e48f91fa1297ba58adf4c
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to bump Weblate.

https://github.com/kumekay/pyaskalono
---
 .../python-modules/pyaskalono/default.nix     | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyaskalono/default.nix

diff --git a/pkgs/development/python-modules/pyaskalono/default.nix b/pkgs/development/python-modules/pyaskalono/default.nix
new file mode 100644
index 000000000000..4107badf2fc2
--- /dev/null
+++ b/pkgs/development/python-modules/pyaskalono/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  rustPlatform,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "pyaskalono";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kumekay";
+    repo = "pyaskalono";
+    tag = "v${version}";
+    hash = "sha256-gNQCtubPs8XjE+ZTuTTzZGkxOhK3/Fv3lDLparaUdaQ=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-rQP6So9tG/9cjB588v+6lp2h+0SjaiWPhKrSXgDYugE=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "askalono" ];
+
+  meta = {
+    description = "Python wrapper for askalono";
+    homepage = "https://github.com/kumekay/pyaskalono/";
+    changelog = "https://github.com/kumekay/pyaskalono/releases/tag/v${version}";
+    license = [ lib.licenses.asl20 ];
+    maintainers = with lib.maintainers; [ erictapen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 981127be3815..8fd06e1cb821 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12941,6 +12941,8 @@ self: super: with self; {
 
   pyarrow-hotfix = callPackage ../development/python-modules/pyarrow-hotfix { };
 
+  pyaskalono = callPackage ../development/python-modules/pyaskalono { };
+
   pyasn = callPackage ../development/python-modules/pyasn { };
 
   pyasn1 = callPackage ../development/python-modules/pyasn1 { };
@@ -19969,6 +19971,8 @@ self: super: with self; {
 
   unicode-rbnf = callPackage ../development/python-modules/unicode-rbnf { };
 
+  unicode-segmentation-rs = callPackage ../development/python-modules/unicode-segmentation-rs { };
+
   unicodecsv = callPackage ../development/python-modules/unicodecsv { };
 
   unicodedata2 = callPackage ../development/python-modules/unicodedata2 { };
