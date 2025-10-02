From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yamlpath: drop
Date: Thu, 02 Oct 2025 01:09:55 +0000
Message-ID: <447869.patch.0a748530d402@nixpkgs.nixlore.dev>
In-Reply-To: <447869@nixpkgs.nixlore.dev>
References: <447869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447869/commits/0a748530d4025ed263ab80c190a0e932801f954d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been marked broken for at least a full release cycle.

Dropping per RFC 180.
---
 pkgs/by-name/ya/yamlpath/package.nix | 55 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/ya/yamlpath/package.nix

diff --git a/pkgs/by-name/ya/yamlpath/package.nix b/pkgs/by-name/ya/yamlpath/package.nix
deleted file mode 100644
index 36d46665e8a1..000000000000
--- a/pkgs/by-name/ya/yamlpath/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  hiera-eyaml,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "yamlpath";
-  version = "3.8.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "wwkimball";
-    repo = "yamlpath";
-    tag = "v${version}";
-    sha256 = "sha256-6N2s/LWFa3mgMQ88rt3IaWk+b2PTWfT7z1mi+ioQEyU=";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    python-dateutil
-    ruamel-yaml
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    hiera-eyaml
-    mock
-    pytest-console-scripts
-    pytestCheckHook
-  ];
-
-  preCheck = ''
-    export PATH=$PATH:$out/bin
-  '';
-
-  pythonImportsCheck = [
-    "yamlpath"
-  ];
-
-  meta = {
-    description = "Command-line processors for YAML/JSON/Compatible data";
-    homepage = "https://github.com/wwkimball/yamlpath";
-    changelog = "https://github.com/wwkimball/yamlpath/releases/tag/v${version}";
-    longDescription = ''
-      Command-line get/set/merge/validate/scan/convert/diff processors for YAML/JSON/Compatible data
-      using powerful, intuitive, command-line friendly syntax
-    '';
-    license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ Flakebi ];
-
-    # No support for ruamel.yaml > 0.17.21
-    # https://github.com/wwkimball/yamlpath/issues/217
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1911c58b7e7c..a68b2bcfc1b1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2747,6 +2747,7 @@ mapAliases {
   yaml-cpp_0_3 = throw "yaml-cpp_0_3 has been removed, as it was unused"; # Added 2025-09-16
   yesplaymusic = throw "YesPlayMusic has been removed as it was broken, unmaintained, and used deprecated Node and Electron versions"; # Added 2024-12-13
   yafaray-core = libyafaray; # Added 2022-09-23
+  yamlpath = throw "'yamlpath' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
   yandex-browser = throw "'yandex-browser' has been removed, as it was broken and unmaintained"; # Added 2025-04-17
   yandex-browser-beta = throw "'yandex-browser-beta' has been removed, as it was broken and unmaintained"; # Added 2025-04-17
   yandex-browser-corporate = throw "'yandex-browser-corporate' has been removed, as it was broken and unmaintained"; # Added 2025-04-17
