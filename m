From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] python3Packages.deezer-python-async: drop
Date: Fri, 31 Jul 2026 10:02:34 +0000
Message-ID: <547702.patch.5c64ddb7a364@nixpkgs.nixlore.dev>
In-Reply-To: <547702@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702/commits/5c64ddb7a364993a335b4b3558e411e99a5ebea9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deezer-python-async/default.nix           | 48 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/development/python-modules/deezer-python-async/default.nix

diff --git a/pkgs/development/python-modules/deezer-python-async/default.nix b/pkgs/development/python-modules/deezer-python-async/default.nix
deleted file mode 100644
index b9be379b016e..000000000000
--- a/pkgs/development/python-modules/deezer-python-async/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  poetry-core,
-
-  # dependencies
-  aiohttp,
-  asyncio-throttle,
-}:
-
-buildPythonPackage rec {
-  pname = "deezer-python-async";
-  version = "0.3.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "music-assistant";
-    repo = "deezer-python-async";
-    tag = "v${version}";
-    hash = "sha256-uuAB+SC/ECG50ox/6Bi+94bAt+YZokeQChpDQUAK+zc=";
-  };
-
-  build-system = [
-    poetry-core
-  ];
-
-  dependencies = [
-    aiohttp
-    asyncio-throttle
-  ];
-
-  doCheck = false; # requires access to the deezer api
-
-  pythonImportsCheck = [
-    "deezer"
-  ];
-
-  meta = {
-    description = "Deezer client for python *but async";
-    homepage = "https://github.com/music-assistant/deezer-python-async";
-    changelog = "https://github.com/music-assistant/deezer-python-async/blob/${src.tag}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d50b7912c90e..423fe683cd34 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -185,6 +185,7 @@ mapAliases {
   debian = throw "'debian' has been renamed to/replaced by 'python-debian'"; # Converted to throw 2025-10-29
   dedupe-pylbfgs = pylbfgs; # added 2026-06-28
   deepsearch-glm = throw "'deepsearch-glm' has been removed due to lack of upstream maintenance"; # Added 2025-03-04
+  deezer-python-async = throw "'deezer-python-async' has been removed because Music-Assistant moved to deezer-python-gql"; # Added 2026-08-21
   derpconf = throw "'derpconf' has been removed because it is unmaintained upstream"; # Added 2026-09-05
   detectron2 = throw "'detectron2' has been removed because it is unmaintained upstream"; # Added 2026-09-06
   dictionaries = throw "'dictionaries' has been removed as it was archived upstream"; # Added 2026-07-20
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 48239f47d243..202edb10f619 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4248,8 +4248,6 @@ self: super: with self; {
 
   deezer-python = callPackage ../development/python-modules/deezer-python { };
 
-  deezer-python-async = callPackage ../development/python-modules/deezer-python-async { };
-
   defang = callPackage ../development/python-modules/defang { };
 
   defcon = callPackage ../development/python-modules/defcon { };
