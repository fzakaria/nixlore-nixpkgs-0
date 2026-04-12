From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.home-assistant-datasets: init at 0.3.0
Date: Sun, 12 Apr 2026 22:46:55 +0000
Message-ID: <509407.patch.a84374b17038@nixpkgs.nixlore.dev>
In-Reply-To: <509407@nixpkgs.nixlore.dev>
References: <509407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509407/commits/a84374b17038bd8e1ceb8c79140e0c54efbd5030
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Collection of datasets for evaluating AI Models in the context of
Home Assistant

https://github.com/allenporter/home-assistant-datasets
---
 .../home-assistant-datasets/default.nix       | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/home-assistant-datasets/default.nix

diff --git a/pkgs/development/python-modules/home-assistant-datasets/default.nix b/pkgs/development/python-modules/home-assistant-datasets/default.nix
new file mode 100644
index 000000000000..256262b4fc22
--- /dev/null
+++ b/pkgs/development/python-modules/home-assistant-datasets/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  google-generativeai,
+  hass-client,
+  jinja2,
+  mashumaro,
+  openai,
+  pyrate-limiter,
+  pytestCheckHook,
+  python-slugify,
+  pyyaml,
+  setuptools-scm,
+  setuptools,
+  synthetic-home,
+  syrupy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "home-assistant-datasets";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "allenporter";
+    repo = "home-assistant-datasets";
+    tag = finalAttrs.version;
+    hash = "sha256-csvjbPtsl7/olJAFmiLES9GH7wAZHxOADTpqbcQbM3s=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    google-generativeai
+    hass-client
+    mashumaro
+    openai
+    pyrate-limiter
+    pyyaml
+    synthetic-home
+  ];
+
+  nativeCheckInputs = [
+    jinja2
+    pytestCheckHook
+    python-slugify
+    syrupy
+  ];
+
+  pythonImportsCheck = [ "home_assistant_datasets" ];
+
+  # Tests want to import Home Assistant as a module
+  doCheck = false;
+
+  meta = {
+    description = "Collection of datasets for evaluating AI Models in the context of Home Assistant";
+    homepage = "https://github.com/allenporter/home-assistant-datasets";
+    changelog = "https://github.com/allenporter/home-assistant-datasets/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe3d43516de8..de8db39d0d0b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7106,6 +7106,8 @@ self: super: with self; {
     callPackage ../development/python-modules/home-assistant-chip-wheels { }
   );
 
+  home-assistant-datasets = callPackage ../development/python-modules/home-assistant-datasets { };
+
   home-connect-async = callPackage ../development/python-modules/home-connect-async { };
 
   homeassistant-stubs = callPackage ../servers/home-assistant/stubs.nix { };
