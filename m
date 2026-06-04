From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spsdk: drop
Date: Thu, 04 Jun 2026 12:23:55 +0000
Message-ID: <527947.patch.70912ace8f10@nixpkgs.nixlore.dev>
In-Reply-To: <527947@nixpkgs.nixlore.dev>
References: <527947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527947/commits/70912ace8f10e58564f04beade86f18768e99497
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 .../python-modules/spsdk-mcu-link/default.nix |   2 -
 .../python-modules/spsdk-pyocd/default.nix    |   2 -
 .../python-modules/spsdk/default.nix          | 153 ------------------
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 -
 5 files changed, 1 insertion(+), 159 deletions(-)
 delete mode 100644 pkgs/development/python-modules/spsdk/default.nix

diff --git a/pkgs/development/python-modules/spsdk-mcu-link/default.nix b/pkgs/development/python-modules/spsdk-mcu-link/default.nix
index 736370c78304..f1ea981acd54 100644
--- a/pkgs/development/python-modules/spsdk-mcu-link/default.nix
+++ b/pkgs/development/python-modules/spsdk-mcu-link/default.nix
@@ -13,7 +13,6 @@
   # tests
   click,
   pytestCheckHook,
-  spsdk,
   writableTmpDirAsHomeHook,
 
   # passthru
@@ -55,7 +54,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     click
     pytestCheckHook
-    spsdk
     writableTmpDirAsHomeHook
   ];
 
diff --git a/pkgs/development/python-modules/spsdk-pyocd/default.nix b/pkgs/development/python-modules/spsdk-pyocd/default.nix
index 5bdea0a977e0..e2f34c6c76e4 100644
--- a/pkgs/development/python-modules/spsdk-pyocd/default.nix
+++ b/pkgs/development/python-modules/spsdk-pyocd/default.nix
@@ -9,7 +9,6 @@
   # dependencies
   pyocd,
   pyocd-pemicro,
-  spsdk,
 
   # tests
   pytestCheckHook,
@@ -51,7 +50,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    spsdk
     writableTmpDirAsHomeHook
   ];
 
diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
deleted file mode 100644
index 7756631eaee8..000000000000
--- a/pkgs/development/python-modules/spsdk/default.nix
+++ /dev/null
@@ -1,153 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-  setuptools-scm,
-
-  # dependencies
-  asn1crypto,
-  bincopy,
-  bitstring,
-  click,
-  click-command-tree,
-  click-option-group,
-  colorama,
-  crcmod,
-  cryptography,
-  deepmerge,
-  fastjsonschema,
-  filelock,
-  hexdump,
-  libusbsio,
-  libuuu,
-  oscrypto,
-  packaging,
-  platformdirs,
-  prettytable,
-  pyasn1,
-  pyocd,
-  pyserial,
-  requests,
-  ruamel-yaml,
-  sly,
-  spsdk-mcu-link,
-  spsdk-pyocd,
-  typing-extensions,
-  x690,
-
-  # tests
-  cookiecutter,
-  ipykernel,
-  pytest-notebook,
-  pytestCheckHook,
-  voluptuous,
-  versionCheckHook,
-  writableTmpDirAsHomeHook,
-}:
-
-buildPythonPackage rec {
-  pname = "spsdk";
-  version = "3.6.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "nxp-mcuxpresso";
-    repo = "spsdk";
-    tag = "v${version}";
-    hash = "sha256-eylowyX4ERXSYuhc/Gy4UEqRSG1GjmeRMJdR0mY5E9I=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools>=72.1,<74" "setuptools" \
-      --replace-fail "setuptools_scm<8.2" "setuptools_scm"
-  '';
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  pythonRelaxDeps = [
-    "cryptography"
-    "filelock"
-    "importlib-metadata"
-    "packaging"
-    "prettytable"
-    "requests"
-    "setuptools_scm"
-    "typing-extensions"
-  ];
-
-  pythonRemoveDeps = [
-    # Remove unneeded unfree package. pyocd-pemicro is only used when
-    # generating a pyinstaller package, which we don't do.
-    "pyocd-pemicro"
-  ];
-
-  dependencies = [
-    asn1crypto
-    bincopy
-    bitstring
-    click
-    click-command-tree
-    click-option-group
-    colorama
-    cookiecutter
-    crcmod
-    cryptography
-    deepmerge
-    fastjsonschema
-    filelock
-    hexdump
-    libusbsio
-    libuuu
-    oscrypto
-    packaging
-    platformdirs
-    prettytable
-    pyasn1
-    pyocd
-    pyserial
-    requests
-    ruamel-yaml
-    sly
-    spsdk-mcu-link
-    spsdk-pyocd
-    typing-extensions
-    x690
-  ];
-
-  pythonImportsCheck = [ "spsdk" ];
-
-  nativeCheckInputs = [
-    cookiecutter
-    ipykernel
-    pytest-notebook
-    pytestCheckHook
-    voluptuous
-    versionCheckHook
-    writableTmpDirAsHomeHook
-  ];
-
-  disabledTests = [
-    # Missing rotk private key
-    "test_general_notebooks"
-
-    # Attempts to access /run
-    "test_nxpimage_famode_export_cli"
-  ];
-
-  meta = {
-    changelog = "https://github.com/nxp-mcuxpresso/spsdk/blob/${src.tag}/docs/release_notes.rst";
-    description = "NXP Secure Provisioning SDK";
-    homepage = "https://github.com/nxp-mcuxpresso/spsdk";
-    license = lib.licenses.bsd3;
-    maintainers = [
-    ];
-    mainProgram = "spsdk";
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 73cd88b2530f..ff0d92664cb4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -583,6 +583,7 @@ mapAliases {
   sphinxcontrib_httpdomain = throw "'sphinxcontrib_httpdomain' has been renamed to/replaced by 'sphinxcontrib-httpdomain'"; # Converted to throw 2025-10-29
   sphinxcontrib_newsfeed = throw "'sphinxcontrib_newsfeed' has been renamed to/replaced by 'sphinxcontrib-newsfeed'"; # Converted to throw 2025-10-29
   sphinxcontrib_plantuml = throw "'sphinxcontrib_plantuml' has been renamed to/replaced by 'sphinxcontrib-plantuml'"; # Converted to throw 2025-10-29
+  spsdk = throw "'spsdk' has been removed as it was broken and unmaintained"; # Added 2026-06-04
   sqlalchemy-utc = throw "'sqlalchemy-utc' has been removed as it was unmaintained upstream"; # Added 2026-03-19
   sqlalchemy-views = throw "'sqlalchemy-views' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-09
   sqlalchemy_migrate = throw "'sqlalchemy_migrate' has been renamed to/replaced by 'sqlalchemy-migrate'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9940f1ae2498..c4c879d6d10b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18706,8 +18706,6 @@ self: super: with self; {
 
   spotipyfree = callPackage ../development/python-modules/spotipyfree { };
 
-  spsdk = callPackage ../development/python-modules/spsdk { };
-
   spsdk-mcu-link = callPackage ../development/python-modules/spsdk-mcu-link { };
 
   spsdk-pyocd = callPackage ../development/python-modules/spsdk-pyocd { };
