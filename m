From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.abx-{dl,plugins,bus,pkg}: init
Date: Mon, 25 May 2026 02:49:19 +0000
Message-ID: <523852.patch.71cd9da81821@nixpkgs.nixlore.dev>
In-Reply-To: <523852@nixpkgs.nixlore.dev>
References: <523852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523852/commits/71cd9da81821a40ae4217bf23c209c709ff52394
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 .../python-modules/abx-dl/default.nix         | 85 +++++++++++++++++++
 .../python-modules/abx-plugins/default.nix    | 62 ++++++++++++++
 .../python-modules/abxbus/default.nix         | 55 ++++++++++++
 .../python-modules/abxpkg/default.nix         | 50 +++++++++++
 pkgs/top-level/python-packages.nix            |  8 ++
 5 files changed, 260 insertions(+)
 create mode 100644 pkgs/development/python-modules/abx-dl/default.nix
 create mode 100644 pkgs/development/python-modules/abx-plugins/default.nix
 create mode 100644 pkgs/development/python-modules/abxbus/default.nix
 create mode 100644 pkgs/development/python-modules/abxpkg/default.nix

diff --git a/pkgs/development/python-modules/abx-dl/default.nix b/pkgs/development/python-modules/abx-dl/default.nix
new file mode 100644
index 000000000000..811f837f73f2
--- /dev/null
+++ b/pkgs/development/python-modules/abx-dl/default.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pdm-backend,
+  abxbus,
+  abxpkg,
+  abx-plugins,
+  pydantic,
+  pydantic-settings,
+  platformdirs,
+  requests,
+  psutil,
+  rich,
+  rich-click,
+  pytestCheckHook,
+}:
+
+let
+  psutilForAbxDl =
+    if lib.versionAtLeast psutil.version "7.2.1" && psutil.version != "7.2.2" then
+      psutil
+    else
+      psutil.overridePythonAttrs (oldAttrs: rec {
+        version = "7.2.1";
+        src = fetchPypi {
+          pname = oldAttrs.pname;
+          inherit version;
+          hash = "sha256-91g67FkEhbQ8pgHdnOoNzWW9e7IdMO9N2/Tqa17RvdM=";
+        };
+        meta = oldAttrs.meta // {
+          changelog = "https://github.com/giampaolo/psutil/blob/release-${version}/HISTORY.rst";
+        };
+      });
+in
+
+buildPythonPackage (finalAttrs: {
+  pname = "abx-dl";
+  version = "1.13.127";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "abx_dl";
+    inherit (finalAttrs) version;
+    hash = "sha256-rWGkhy2i/dK7ToMPWduMggpvZz45oAYf1ybaKrPHrrw=";
+  };
+
+  build-system = [
+    pdm-backend
+  ];
+
+  dependencies = [
+    abxbus
+    abxpkg
+    abx-plugins
+    pydantic
+    pydantic-settings
+    platformdirs
+    requests
+    psutilForAbxDl
+    rich
+    rich-click
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # Tests invoke live network requests to download URLs for archiving
+  doCheck = false;
+
+  # abx_dl.config creates its CONFIG_DIR at import time; needs a writable HOME
+  env.HOME = "/tmp";
+
+  pythonImportsCheck = [ "abx_dl" ];
+
+  meta = {
+    changelog = "https://github.com/ArchiveBox/abx-dl/releases";
+    description = "One-shot CLI downloader powered by the ArchiveBox plugin ecosystem";
+    homepage = "https://github.com/ArchiveBox/abx-dl";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    mainProgram = "abx-dl";
+  };
+})
diff --git a/pkgs/development/python-modules/abx-plugins/default.nix b/pkgs/development/python-modules/abx-plugins/default.nix
new file mode 100644
index 000000000000..c51c76a22f66
--- /dev/null
+++ b/pkgs/development/python-modules/abx-plugins/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  abxbus,
+  abxpkg,
+  imagesize,
+  httpx,
+  rich-click,
+  requests,
+  uv,
+  websockets,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "abx-plugins";
+  version = "1.13.162";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "abx_plugins";
+    inherit (finalAttrs) version;
+    hash = "sha256-h27ikNrMS1aC7no1vJ7AktZ+QZPGsDFO4SzFR16gyEU=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    abxbus
+    abxpkg
+    imagesize
+    rich-click
+    uv
+  ];
+
+  optional-dependencies.opencode = [
+    httpx
+    requests
+    websockets
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # Tests invoke live network requests to resolve plugin binary downloads
+  doCheck = false;
+
+  pythonImportsCheck = [ "abx_plugins" ];
+
+  meta = {
+    changelog = "https://github.com/ArchiveBox/abx-plugins/releases";
+    description = "ArchiveBox-compatible plugin suite with hooks, configs, and binary manifests for Chrome, yt-dlp, wget, and more";
+    homepage = "https://github.com/ArchiveBox/abx-plugins";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/development/python-modules/abxbus/default.nix b/pkgs/development/python-modules/abxbus/default.nix
new file mode 100644
index 000000000000..ee2114442067
--- /dev/null
+++ b/pkgs/development/python-modules/abxbus/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  uv-build,
+  pydantic,
+  typing-extensions,
+  uuid7,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "abxbus";
+  version = "2.5.74";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-0+nmCXBN2v3xuTXuAlR4lWvFzV8ZJTx4huDFYctgusM=";
+  };
+
+  postPatch = ''
+    # Relax upstream build-system and runtime pins to use nixpkgs versions
+    substituteInPlace pyproject.toml \
+      --replace-fail '"uv_build>=0.11.11,<0.12.0"' '"uv_build"' \
+      --replace-fail '"pydantic>=2.13.4"' '"pydantic>=2.0.0"'
+  '';
+
+  build-system = [
+    uv-build
+  ];
+
+  dependencies = [
+    pydantic
+    typing-extensions
+    uuid7
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # Tests require optional bridge integrations (redis, nats, asyncpg) not packaged here
+  doCheck = false;
+
+  pythonImportsCheck = [ "abxbus" ];
+
+  meta = {
+    changelog = "https://github.com/ArchiveBox/abxbus/releases";
+    description = "Pydantic-powered event bus for the ArchiveBox plugin ecosystem";
+    homepage = "https://github.com/ArchiveBox/abxbus";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/development/python-modules/abxpkg/default.nix b/pkgs/development/python-modules/abxpkg/default.nix
new file mode 100644
index 000000000000..5cd1c9d53bd9
--- /dev/null
+++ b/pkgs/development/python-modules/abxpkg/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  platformdirs,
+  pydantic,
+  rich-click,
+  typing-extensions,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "abxpkg";
+  version = "1.13.35";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-sKGlEx/l4Nmgt86yhD0vykfQmS3Jd52tY9UUBLMtaJE=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    platformdirs
+    pydantic
+    rich-click
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # Tests invoke package manager CLIs (apt, brew, npm) not available in the sandbox
+  doCheck = false;
+
+  pythonImportsCheck = [ "abxpkg" ];
+
+  meta = {
+    changelog = "https://github.com/ArchiveBox/abxpkg/releases";
+    description = "Modern Python library for detecting and managing system dependencies via apt, brew, pip, and npm";
+    homepage = "https://github.com/ArchiveBox/abxpkg";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 942cb346511f..aa88406b47d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -43,6 +43,14 @@ self: super: with self; {
 
   absl-py = callPackage ../development/python-modules/absl-py { };
 
+  abx-dl = callPackage ../development/python-modules/abx-dl { };
+
+  abx-plugins = callPackage ../development/python-modules/abx-plugins { };
+
+  abxbus = callPackage ../development/python-modules/abxbus { };
+
+  abxpkg = callPackage ../development/python-modules/abxpkg { };
+
   accelerate = callPackage ../development/python-modules/accelerate { };
 
   accessible-pygments = callPackage ../development/python-modules/accessible-pygments { };
