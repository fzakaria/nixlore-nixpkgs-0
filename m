From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] python3Packages.ailment: remove
Date: Thu, 20 Aug 2026 23:03:14 +0000
Message-ID: <554851.patch.94fdea31cf38@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851/commits/94fdea31cf382e5bb6a2126032dcd4c43cce0b88
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ailment is now bundled with angr. Leave a migration error for the removed attribute.

Assisted-by: OpenAI Codex (GPT-6)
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
index e374d3750af9..35a0c931448c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -80,6 +80,7 @@ mapAliases {
   adbc-driver-bigquery = throw "'adbc-driver-bigquery' has been removed due to being archived upstream"; # added 2026-08-05
   adbc-driver-snowflake = throw "'adbc-driver-snowflake' has been removed due to being archived upstream"; # added 2026-08-05
   advocate = throw "'advocate' has been removed due to being archived upstream and unused"; # added 2026-07-01
+  ailment = throw "'ailment' has been merged into 'angr'"; # Added 2026-08-20
   aioinflux = throw "'aioinflux' was removed because it is abandoned upstream. For InfluxDB v2+ support, please use the official Python client library"; # Added 2026-01-15
   aiosasl = throw "'aiosasl' was removed because it is abandoned upstream and does not work on modern Python versions."; # Added 2026-06-28
   aiosenz = throw "aiosenz was removed because Home Assistant switched to pysenz"; # added 2025-12-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 85301e4c26f5..0ccb5a0f0958 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -174,8 +174,6 @@ self: super: with self; {
 
   aigpy = callPackage ../development/python-modules/aigpy { };
 
-  ailment = callPackage ../development/python-modules/ailment { };
-
   aio-geojson-client = callPackage ../development/python-modules/aio-geojson-client { };
 
   aio-geojson-generic-client =
