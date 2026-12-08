From: "David Lynch" <dlynch@cloudsmith.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chore(cloudsmith-cli): update cloudsmith-cli to 1.32.2
Date: Tue, 08 Dec 2026 11:35:32 +0000
Message-ID: <599202.patch.e8d3cb267a04@nixpkgs.nixlore.dev>
In-Reply-To: <599202@nixpkgs.nixlore.dev>
References: <599202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599202/commits/e8d3cb267a04e8cb9bc3c100144404d94f533f91
X-GitHub-Login: coillteoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudsmith-cli/package.nix    | 39 +++++++++++++------
 .../python-modules/cloudsmith-api/default.nix |  6 ++-
 .../python-modules/python-toon/default.nix    | 34 ++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 68 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/development/python-modules/python-toon/default.nix

diff --git a/pkgs/by-name/cl/cloudsmith-cli/package.nix b/pkgs/by-name/cl/cloudsmith-cli/package.nix
index 7e80ae30f395..b2881ab8c2e0 100644
--- a/pkgs/by-name/cl/cloudsmith-cli/package.nix
+++ b/pkgs/by-name/cl/cloudsmith-cli/package.nix
@@ -6,37 +6,50 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cloudsmith-cli";
-  version = "1.9.4";
+  version = "1.32.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloudsmith-io";
     repo = "cloudsmith-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VfP7Bu8+F1bHiwceI9s+vHq76wEkG6+hJZe5jZgVm90=";
+    hash = "sha256-1TcEclMFldAJ+id5pu271Ag6Nf6EdcKE48yg9Y4cD0s=";
   };
 
   postPatch = ''
-    # Fix compatibility with urllib3 >= 2.0 - method_whitelist renamed to allowed_methods
-    # https://github.com/cloudsmith-io/cloudsmith-cli/pull/148
-    substituteInPlace cloudsmith_cli/core/rest.py \
-      --replace-fail 'method_whitelist=False' 'allowed_methods=False'
-    substituteInPlace setup.py \
-      --replace-fail 'urllib3<2.0' 'urllib3'
+    substituteInPlace pyproject.toml \
+      --replace-fail 'setuptools==84.2.1' 'setuptools' \
+      --replace-fail 'wheel==0.48.0' 'wheel'
   '';
 
-  build-system = with python3Packages; [ setuptools ];
+  build-system = with python3Packages; [
+    setuptools
+    wheel
+  ];
 
   dependencies = with python3Packages; [
+    certifi
     click
     click-configfile
     click-didyoumean
     click-spinner
     cloudsmith-api
+    cryptography
+    json5
     keyring
+    keyrings-alt
+    keyrings-cryptfile
+    mcp
+    pydantic-settings
+    pyjwt
+    python-toon
     requests
     requests-toolbelt
+    rich
     semver
+    sentry-sdk
+    starlette
+    tomlkit
     urllib3
   ];
 
@@ -45,6 +58,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pytest-cov-stub
     freezegun
     httpretty
+    boto3
+    google-auth
   ];
 
   pythonImportsCheck = [
@@ -56,12 +71,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # and no user strings like LOGNAME or USER is set, getpass will call
     # getpwuid() which will then fail when we enable auto-allocate-uids.
     export USER=nixbld
-    # https://github.com/NixOS/nixpkgs/issues/255262
-    cd "$out"
   '';
 
   disabledTests = [
     "TestMainCommand"
+    # fail in the build sandbox
+    "test_yes_skips_the_pre_write_get_entirely"
+    "test_declining_writes_and_says_nothing"
+    "test_cli_install_docker_has_no_next_steps"
   ];
 
   meta = {
diff --git a/pkgs/development/python-modules/cloudsmith-api/default.nix b/pkgs/development/python-modules/cloudsmith-api/default.nix
index fc9e3f0ca5f2..77b567474b98 100644
--- a/pkgs/development/python-modules/cloudsmith-api/default.nix
+++ b/pkgs/development/python-modules/cloudsmith-api/default.nix
@@ -10,13 +10,15 @@
 
 buildPythonPackage rec {
   pname = "cloudsmith-api";
-  version = "2.0.31";
+  version = "2.0.43";
   format = "wheel";
 
   src = fetchPypi {
     pname = "cloudsmith_api";
     inherit format version;
-    hash = "sha256-9ti9KInltYsGqB8pgJEbrliWMRYf0rRSTK40beDXLU4=";
+    python = "py3";
+    dist = "py3";
+    hash = "sha256-DGMJ3mfVvtMEzsOAr00/yDAp3uMSVksC1e96RIVBOtA=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/python-toon/default.nix b/pkgs/development/python-modules/python-toon/default.nix
new file mode 100644
index 000000000000..1bdd3f8581c5
--- /dev/null
+++ b/pkgs/development/python-modules/python-toon/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "python-toon";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "xaviviro";
+    repo = "python-toon";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TogiwfV6J3VBqH2g+CNpYkudSAuvMYgZFmXszc78yPk=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "toon" ];
+
+  meta = {
+    description = "TOON (Token-Oriented Object Notation) encoder/decoder for Python";
+    homepage = "https://github.com/xaviviro/python-toon";
+    changelog = "https://github.com/xaviviro/python-toon/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e7fd0811c60..4b71246dc8db 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17647,6 +17647,8 @@ self: super: with self; {
 
   python-telegram-bot = callPackage ../development/python-modules/python-telegram-bot { };
 
+  python-toon = callPackage ../development/python-modules/python-toon { };
+
   python-toolbox = callPackage ../development/python-modules/python-toolbox { };
 
   python-transip = callPackage ../development/python-modules/python-transip { };
