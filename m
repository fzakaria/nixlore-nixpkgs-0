From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.ailment: drop
Date: Mon, 12 Oct 2026 09:56:27 +0000
Message-ID: <573135.patch.2bf8f9bc691e@nixpkgs.nixlore.dev>
In-Reply-To: <573135@nixpkgs.nixlore.dev>
References: <573135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573135/commits/2bf8f9bc691edec581a6601b74837a3302ef47a6
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ailment/default.nix        | 40 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 42 deletions(-)
 delete mode 100644 pkgs/development/python-modules/ailment/default.nix

diff --git a/pkgs/development/python-modules/ailment/default.nix b/pkgs/development/python-modules/ailment/default.nix
deleted file mode 100644
index 1163d72f6f5e..000000000000
--- a/pkgs/development/python-modules/ailment/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pyvex,
-  setuptools,
-  typing-extensions,
-}:
-
-buildPythonPackage rec {
-  pname = "ailment";
-  version = "9.2.158";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "angr";
-    repo = "ailment";
-    tag = "v${version}";
-    hash = "sha256-WnDtJaEpka6IhYOfOb2DZY0Hd8ghIn8mY5AuF/JktLg=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    pyvex
-    typing-extensions
-  ];
-
-  # Tests depend on angr (possibly a circular dependency)
-  doCheck = false;
-
-  pythonImportsCheck = [ "ailment" ];
-
-  meta = {
-    description = "Angr Intermediate Language";
-    homepage = "https://github.com/angr/ailment";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa0726fd3d55..557ffde69fb4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -174,8 +174,6 @@ self: super: with self; {
 
   aigpy = callPackage ../development/python-modules/aigpy { };
 
-  ailment = callPackage ../development/python-modules/ailment { };
-
   aio-geojson-client = callPackage ../development/python-modules/aio-geojson-client { };
 
   aio-geojson-generic-client =
