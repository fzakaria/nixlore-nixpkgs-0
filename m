From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.ailment: remove
Date: Thu, 05 Feb 2026 16:45:07 +0000
Message-ID: <487341.patch.8738e23d19b8@nixpkgs.nixlore.dev>
In-Reply-To: <487341@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341/commits/8738e23d19b8b068b9ee48394e765dac8f3e0582
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ailment/default.nix        | 40 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 42 deletions(-)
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
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index ab1aada943de..35fc7c8cb47e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -76,6 +76,7 @@ mapAliases {
 
   # keep-sorted start case=no numeric=yes
   abodepy = throw "'abodepy' has been renamed to/replaced by 'jaraco-abode'"; # Converted to throw 2025-10-29
+  ailment = throw "'ailment' has been merged with 'angr'."; # Added 2026-02-04
   aioinflux = throw "'aioinflux' was removed because it is abandonned upstream. For InfluxDB v2+ support, please use the official Python client library"; # Added 2026-01-15
   aiosenz = throw "aiosenz was removed because Home Assistant switched to pysenz"; # added 2025-12-29
   aioshutil = throw "'aioshutil' was removed because uiprotect no longer depends on it"; # added 2026-02-16
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3a3f353bd20a..a947827ad93c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -162,8 +162,6 @@ self: super: with self; {
 
   aigpy = callPackage ../development/python-modules/aigpy { };
 
-  ailment = callPackage ../development/python-modules/ailment { };
-
   aio-geojson-client = callPackage ../development/python-modules/aio-geojson-client { };
 
   aio-geojson-generic-client =
