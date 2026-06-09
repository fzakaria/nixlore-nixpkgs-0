From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.credsweeper: init at 1.16.0
Date: Tue, 09 Jun 2026 10:30:08 +0000
Message-ID: <529868.patch.10460c59cba4@nixpkgs.nixlore.dev>
In-Reply-To: <529868@nixpkgs.nixlore.dev>
References: <529868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529868/commits/10460c59cba454e8ed05e6d96146018edb158598
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to detect credentials in any directories or files

https://github.com/Samsung/CredSweeper
---
 pkgs/by-name/cr/credsweeper/package.nix       |   1 +
 .../python-modules/credsweeper/default.nix    | 107 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 110 insertions(+)
 create mode 100644 pkgs/by-name/cr/credsweeper/package.nix
 create mode 100644 pkgs/development/python-modules/credsweeper/default.nix

diff --git a/pkgs/by-name/cr/credsweeper/package.nix b/pkgs/by-name/cr/credsweeper/package.nix
new file mode 100644
index 000000000000..56fd0e14bb7b
--- /dev/null
+++ b/pkgs/by-name/cr/credsweeper/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication credsweeper
diff --git a/pkgs/development/python-modules/credsweeper/default.nix b/pkgs/development/python-modules/credsweeper/default.nix
new file mode 100644
index 000000000000..df3793d3da01
--- /dev/null
+++ b/pkgs/development/python-modules/credsweeper/default.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  base58,
+  beautifulsoup4,
+  buildPythonPackage,
+  colorama,
+  cryptography,
+  deepdiff,
+  fetchFromGitHub,
+  gitpython,
+  hatchling,
+  humanfriendly,
+  hypothesis,
+  lxml,
+  nix-update-script,
+  numpy,
+  odfpy,
+  onnxruntime,
+  openpyxl,
+  pandas,
+  pdfminer-six,
+  pybase62,
+  pyjks,
+  pytestCheckHook,
+  python-dateutil,
+  python-docx,
+  python-pptx,
+  pyxlsb,
+  pyyaml,
+  rpmfile,
+  striprtf,
+  whatthepatch,
+  xlrd,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "credsweeper";
+  version = "1.16.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Samsung";
+    repo = "CredSweeper";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DiIT7DzH6ut/Ax2qgga5vKjeXocROGbHdARLWJijejY=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    base58
+    beautifulsoup4
+    colorama
+    cryptography
+    gitpython
+    humanfriendly
+    lxml
+    numpy
+    odfpy
+    onnxruntime
+    openpyxl
+    pandas
+    pdfminer-six
+    pybase62
+    pyjks
+    python-dateutil
+    python-docx
+    python-pptx
+    pyxlsb
+    pyyaml
+    rpmfile
+    striprtf
+    whatthepatch
+    xlrd
+  ];
+
+  nativeCheckInputs = [
+    deepdiff
+    hypothesis
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "credsweeper" ];
+
+  disabledTests = [
+    # Probability tests
+    "test_data_p"
+    "test_depth_n"
+    "test_depth_p"
+    "test_match_n"
+    "test_multi_jobs_p"
+    "test_rules_ml_p"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to detect credentials in any directories or files";
+    homepage = "https://github.com/Samsung/CredSweeper";
+    changelog = "https://github.com/Samsung/CredSweeper/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "credsweeper";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2cdd34dba034..a0772cc3ad93 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3338,6 +3338,8 @@ self: super: with self; {
 
   credstash = callPackage ../development/python-modules/credstash { };
 
+  credsweeper = callPackage ../development/python-modules/credsweeper { };
+
   crewai = callPackage ../development/python-modules/crewai { };
 
   crispy-bootstrap3 = callPackage ../development/python-modules/crispy-bootstrap3 { };
