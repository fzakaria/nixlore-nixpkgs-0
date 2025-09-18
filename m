From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python3Packages.pydantic-yaml: remove package
Date: Thu, 18 Sep 2025 10:31:10 +0000
Message-ID: <443998.patch.806139d05dae@nixpkgs.nixlore.dev>
In-Reply-To: <443998@nixpkgs.nixlore.dev>
References: <443998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443998/commits/806139d05daeeb55c1059642a1afb5eb50dfa23e
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydantic-yaml/default.nix  | 57 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 59 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pydantic-yaml/default.nix

diff --git a/pkgs/development/python-modules/pydantic-yaml/default.nix b/pkgs/development/python-modules/pydantic-yaml/default.nix
deleted file mode 100644
index 1f92908e4ee3..000000000000
--- a/pkgs/development/python-modules/pydantic-yaml/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pydantic,
-  ruamel-yaml,
-  typing-extensions,
-  setuptools-scm,
-  pytest-mock,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "pydantic-yaml";
-  version = "1.6.0";
-
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "NowanIlfideme";
-    repo = "pydantic-yaml";
-    tag = "v${version}";
-    hash = "sha256-n5QWVHgYAg+Ad7Iv6CBSRQcl8lv4ZtcFMiC2ZHyi414=";
-  };
-
-  postPatch = ''
-    substituteInPlace src/pydantic_yaml/version.py \
-      --replace-fail "0.0.0" "${version}"
-  '';
-
-  build-system = [ setuptools-scm ];
-
-  dependencies = [
-    pydantic
-    ruamel-yaml
-    typing-extensions
-  ];
-
-  pythonImportsCheck = [ "pydantic_yaml" ];
-
-  nativeCheckInputs = [
-    pytest-mock
-    pytestCheckHook
-  ];
-
-  meta = {
-    description = "Small helper library that adds some YAML capabilities to pydantic";
-    homepage = "https://github.com/NowanIlfideme/pydantic-yaml";
-    changelog = "https://github.com/NowanIlfideme/pydantic-yaml/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      adhityaravi
-      bepri
-      dstathis
-    ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 091886be25bf..cc8fac1e4cc6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12801,8 +12801,6 @@ self: super: with self; {
 
   pydantic-settings = callPackage ../development/python-modules/pydantic-settings { };
 
-  pydantic-yaml = callPackage ../development/python-modules/pydantic-yaml { };
-
   pydantic_1 = callPackage ../development/python-modules/pydantic/1.nix { };
 
   pydash = callPackage ../development/python-modules/pydash { };
