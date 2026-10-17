From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] {nab,python3Packages.nab*}: init at 0.0.21
Date: Sat, 17 Oct 2026 14:06:15 +0000
Message-ID: <575276.patch.4436138827a5@nixpkgs.nixlore.dev>
In-Reply-To: <575276@nixpkgs.nixlore.dev>
References: <575276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575276/commits/4436138827a5e49b9ee957af0654c5d4370cf1da
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: gpt-6.1-sol (high, codex)
---
 pkgs/by-name/na/nab/package.nix               |  4 +
 .../python-modules/nab-index/default.nix      | 51 ++++++++++++
 .../python-modules/nab-markersets/default.nix | 36 ++++++++
 .../python-modules/nab-project/default.nix    | 56 +++++++++++++
 .../python-modules/nab-provider/default.nix   | 40 +++++++++
 .../python-modules/nab-resolver/default.nix   | 31 +++++++
 .../python-modules/nab/default.nix            | 82 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 12 +++
 8 files changed, 312 insertions(+)
 create mode 100644 pkgs/by-name/na/nab/package.nix
 create mode 100644 pkgs/development/python-modules/nab-index/default.nix
 create mode 100644 pkgs/development/python-modules/nab-markersets/default.nix
 create mode 100644 pkgs/development/python-modules/nab-project/default.nix
 create mode 100644 pkgs/development/python-modules/nab-provider/default.nix
 create mode 100644 pkgs/development/python-modules/nab-resolver/default.nix
 create mode 100644 pkgs/development/python-modules/nab/default.nix

diff --git a/pkgs/by-name/na/nab/package.nix b/pkgs/by-name/na/nab/package.nix
new file mode 100644
index 000000000000..fe16ba04e9e7
--- /dev/null
+++ b/pkgs/by-name/na/nab/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication nab
diff --git a/pkgs/development/python-modules/nab-index/default.nix b/pkgs/development/python-modules/nab-index/default.nix
new file mode 100644
index 000000000000..7f8baa2fc75c
--- /dev/null
+++ b/pkgs/development/python-modules/nab-index/default.nix
@@ -0,0 +1,51 @@
+{
+  buildPythonPackage,
+  hatchling,
+  httpx,
+  httpx2,
+  nab,
+  nab-provider,
+  packaging,
+  truststore,
+  typing-extensions,
+  urllib3,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "nab-index";
+  inherit (nab) src version;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/nab-index";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    nab-provider
+    packaging
+    truststore
+    typing-extensions
+    urllib3
+  ];
+
+  optional-dependencies = {
+    httpx = [ httpx ] ++ httpx.optional-dependencies.http2;
+    httpx2 = [ httpx2 ] ++ httpx2.optional-dependencies.http2;
+  };
+
+  # The `nab` package runs this package's tests.
+  doCheck = false;
+  passthru.tests = { inherit nab; };
+
+  pythonImportsCheck = [ "nab_index" ];
+
+  meta = {
+    description = "PyPI Simple API client and on-disk cache for nab";
+    inherit (nab.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      ;
+  };
+})
diff --git a/pkgs/development/python-modules/nab-markersets/default.nix b/pkgs/development/python-modules/nab-markersets/default.nix
new file mode 100644
index 000000000000..c8e04883dd40
--- /dev/null
+++ b/pkgs/development/python-modules/nab-markersets/default.nix
@@ -0,0 +1,36 @@
+{
+  buildPythonPackage,
+  hatchling,
+  nab,
+  packaging,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "nab-markersets";
+  inherit (nab) src version;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/nab-markersets";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    packaging
+  ];
+
+  # The `nab` package runs this package's tests.
+  doCheck = false;
+  passthru.tests = { inherit nab; };
+
+  pythonImportsCheck = [ "nab_markersets" ];
+
+  meta = {
+    description = "PEP 508 marker algebra with markers as sets of environments";
+    inherit (nab.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      ;
+  };
+})
diff --git a/pkgs/development/python-modules/nab-project/default.nix b/pkgs/development/python-modules/nab-project/default.nix
new file mode 100644
index 000000000000..c02b20a47d7b
--- /dev/null
+++ b/pkgs/development/python-modules/nab-project/default.nix
@@ -0,0 +1,56 @@
+{
+  buildPythonPackage,
+  build,
+  hatchling,
+  installer,
+  nab-index,
+  nab-markersets,
+  nab-provider,
+  nab-resolver,
+  nab,
+  packaging,
+  pyproject-hooks,
+  tomli-w,
+  tomli,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "nab-project";
+  inherit (nab) src version;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/nab-project";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    build
+    installer
+    nab-index
+    nab-markersets
+    nab-provider
+    nab-resolver
+    packaging
+    pyproject-hooks
+    tomli
+    tomli-w
+    typing-extensions
+  ];
+
+  # The `nab` package runs this package's tests.
+  doCheck = false;
+  passthru.tests = { inherit nab; };
+
+  pythonImportsCheck = [ "nab_project" ];
+
+  meta = {
+    description = "Resolve orchestration, lockfile generation, and downloads for nab";
+    inherit (nab.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      ;
+  };
+})
diff --git a/pkgs/development/python-modules/nab-provider/default.nix b/pkgs/development/python-modules/nab-provider/default.nix
new file mode 100644
index 000000000000..d18dc70140c3
--- /dev/null
+++ b/pkgs/development/python-modules/nab-provider/default.nix
@@ -0,0 +1,40 @@
+{
+  buildPythonPackage,
+  hatchling,
+  nab-markersets,
+  nab-resolver,
+  nab,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "nab-provider";
+  inherit (nab) src version;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/nab-provider";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    nab-markersets
+    nab-resolver
+    typing-extensions
+  ];
+
+  # The `nab` package runs this package's tests.
+  doCheck = false;
+  passthru.tests = { inherit nab; };
+
+  pythonImportsCheck = [ "nab_provider" ];
+
+  meta = {
+    description = "IO-free Python packaging policy and resolution logic";
+    inherit (nab.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      ;
+  };
+})
diff --git a/pkgs/development/python-modules/nab-resolver/default.nix b/pkgs/development/python-modules/nab-resolver/default.nix
new file mode 100644
index 000000000000..f931a8f3e568
--- /dev/null
+++ b/pkgs/development/python-modules/nab-resolver/default.nix
@@ -0,0 +1,31 @@
+{
+  buildPythonPackage,
+  hatchling,
+  nab,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "nab-resolver";
+  inherit (nab) src version;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/nab-resolver";
+
+  build-system = [ hatchling ];
+
+  # The `nab` package runs this package's tests.
+  doCheck = false;
+  passthru.tests = { inherit nab; };
+
+  pythonImportsCheck = [ "nab_resolver" ];
+
+  meta = {
+    description = "Generic PubGrub dependency resolver core";
+    inherit (nab.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      ;
+  };
+})
diff --git a/pkgs/development/python-modules/nab/default.nix b/pkgs/development/python-modules/nab/default.nix
new file mode 100644
index 000000000000..3342a0b589d3
--- /dev/null
+++ b/pkgs/development/python-modules/nab/default.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  gitMinimal,
+  hatchling,
+  hypothesis,
+  nab-index,
+  nab-markersets,
+  nab-project,
+  nab-provider,
+  nab-resolver,
+  pytestCheckHook,
+  pytest-timeout,
+  pytest-xdist,
+  respx,
+  tomli,
+  tomlkit,
+  typing-extensions,
+  versionCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "nab";
+  version = "0.0.21";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "notatallshaw";
+    repo = "nab";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1oxE/qJ0GAmkYcR1FJ5PXIwik5dpz2b9Q20prIbvwYU=";
+  };
+
+  __darwinAllowLocalNetworking = true;
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    nab-index
+    nab-markersets
+    nab-project
+    nab-provider
+    nab-resolver
+    tomli
+    typing-extensions
+  ];
+
+  optional-dependencies = {
+    inherit (nab-index.optional-dependencies) httpx httpx2;
+  };
+
+  nativeCheckInputs = [
+    gitMinimal
+    hypothesis
+    pytestCheckHook
+    pytest-timeout
+    pytest-xdist
+    respx
+    tomlkit
+    versionCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  makeWrapperArgs = [
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ gitMinimal ])
+  ];
+
+  pythonImportsCheck = [ "nab" ];
+
+  meta = {
+    description = "PubGrub-based dependency resolver for Python packages";
+    homepage = "https://github.com/notatallshaw/nab";
+    changelog = "https://github.com/notatallshaw/nab/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mdaniels5757 ];
+    mainProgram = "nab";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c5408ff15569..c3169022a260 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11869,6 +11869,18 @@ self: super: with self; {
 
   myuplink = callPackage ../development/python-modules/myuplink { };
 
+  nab = callPackage ../development/python-modules/nab { };
+
+  nab-index = callPackage ../development/python-modules/nab-index { };
+
+  nab-markersets = callPackage ../development/python-modules/nab-markersets { };
+
+  nab-project = callPackage ../development/python-modules/nab-project { };
+
+  nab-provider = callPackage ../development/python-modules/nab-provider { };
+
+  nab-resolver = callPackage ../development/python-modules/nab-resolver { };
+
   nad-receiver = callPackage ../development/python-modules/nad-receiver { };
 
   nagiosplugin = callPackage ../development/python-modules/nagiosplugin { };
