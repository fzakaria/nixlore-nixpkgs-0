From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyreaderwriterlock: drop
Date: Sat, 21 Mar 2026 12:31:31 +0000
Message-ID: <501928.patch.ba98e8b01793@nixpkgs.nixlore.dev>
In-Reply-To: <501928@nixpkgs.nixlore.dev>
References: <501928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501928/commits/ba98e8b017936f32389d40f32c217063e50c78b4
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyreaderwriterlock has been abandoned upstream since August 2023 [1]
and is broken with Python 3.14 [2].

[1] https://github.com/elarivie/pyReaderWriterLock
[2] https://hydra.nixos.org/build/324646934/nixlog/1
---
 .../pyreaderwriterlock/default.nix            | 43 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 45 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyreaderwriterlock/default.nix

diff --git a/pkgs/development/python-modules/pyreaderwriterlock/default.nix b/pkgs/development/python-modules/pyreaderwriterlock/default.nix
deleted file mode 100644
index 4e5ae15f9f58..000000000000
--- a/pkgs/development/python-modules/pyreaderwriterlock/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonPackage,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  typing-extensions,
-
-  # tests
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "pyreaderwriterlock";
-  version = "1.0.9";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "elarivie";
-    repo = "pyReaderWriterLock";
-    tag = "v${version}";
-    hash = "sha256-8FC+4aDgGpF1BmOdlkFtMy7OfWdSmvn9fjKXSmmeJlg=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ typing-extensions ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "readerwriterlock" ];
-
-  meta = {
-    changelog = "https://github.com/elarivie/pyReaderWriterLock/blob/master/CHANGELOG.md";
-    description = "Implementation of the Readers-writers problem";
-    homepage = "https://github.com/elarivie/pyReaderWriterLock";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ MayNiklas ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b740bfcb3cf5..666e2fd932a8 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -412,6 +412,7 @@ mapAliases {
   pyramid_mako = throw "'pyramid_mako' has been renamed to/replaced by 'pyramid-mako'"; # Converted to throw 2025-10-29
   pyramid_multiauth = throw "'pyramid_multiauth' has been renamed to/replaced by 'pyramid-multiauth'"; # Converted to throw 2025-10-29
   pyreadability = throw "'pyreadability' has been renamed to/replaced by 'readability-lxml'"; # Converted to throw 2025-10-29
+  pyreaderwriterlock = throw "'pyreaderwriterlock' has been removed as it was unmaintained upstream"; # Added 2026-03-21
   pyRFC3339 = throw "'pyRFC3339' has been renamed to/replaced by 'pyrfc3339'"; # Converted to throw 2025-10-29
   Pyro4 = throw "'Pyro4' has been renamed to/replaced by 'pyro4'"; # Converted to throw 2025-10-29
   Pyro5 = throw "'Pyro5' has been renamed to/replaced by 'pyro5'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d63ceadbc1cb..70b8ddb7d200 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14749,8 +14749,6 @@ self: super: with self; {
 
   pyre-extensions = callPackage ../development/python-modules/pyre-extensions { };
 
-  pyreaderwriterlock = callPackage ../development/python-modules/pyreaderwriterlock { };
-
   pyreadstat = callPackage ../development/python-modules/pyreadstat { };
 
   pyrealsense2 = toPythonModule (
