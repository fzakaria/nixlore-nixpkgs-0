From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.rtsp-to-webrtc: remove
Date: Sat, 20 Sep 2025 09:59:19 +0000
Message-ID: <444582.patch.4fab32231089@nixpkgs.nixlore.dev>
In-Reply-To: <444582@nixpkgs.nixlore.dev>
References: <444582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444582/commits/4fab32231089f5cdb09ee5f6f268bab5b432ac36
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rtsp-to-webrtc is no longer maintained and archived
---
 .../python-modules/rtsp-to-webrtc/default.nix | 44 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/development/python-modules/rtsp-to-webrtc/default.nix

diff --git a/pkgs/development/python-modules/rtsp-to-webrtc/default.nix b/pkgs/development/python-modules/rtsp-to-webrtc/default.nix
deleted file mode 100644
index b889b4826a16..000000000000
--- a/pkgs/development/python-modules/rtsp-to-webrtc/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytest-aiohttp,
-  pytestCheckHook,
-  pythonOlder,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "rtsp-to-webrtc";
-  version = "0.6.1";
-  pyproject = true;
-
-  disabled = pythonOlder "3.10";
-
-  src = fetchFromGitHub {
-    owner = "allenporter";
-    repo = "rtsp-to-webrtc-client";
-    tag = version;
-    hash = "sha256-D022d2CDKtHTuvEGo8GkOGWHi5sV4g6UwNB9xS2xxIs=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ aiohttp ];
-
-  nativeCheckInputs = [
-    pytest-aiohttp
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "rtsp_to_webrtc" ];
-
-  meta = with lib; {
-    description = "Module for RTSPtoWeb and RTSPtoWebRTC";
-    homepage = "https://github.com/allenporter/rtsp-to-webrtc-client";
-    changelog = "https://github.com/allenporter/rtsp-to-webrtc-client/releases/tag/${version}";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 869086c0154a..2f8e85a9e66a 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -730,6 +730,7 @@ mapAliases ({
   ROPGadget = ropgadget; # added 2021-07-06
   rotate-backups = throw "rotate-backups was removed in favor of the top-level rotate-backups"; # added 2021-07-01
   rtslib = rtslib-fb; # added 2025-03-14
+  rtsp-to-webrtc = throw "rtsp-to-webrtc has been removed because it is unmaintained"; # added 2025-09-20
   ruamel_base = ruamel-base; # added 2021-11-01
   ruamel_yaml = ruamel-yaml; # added 2021-11-01
   ruamel_yaml_clib = ruamel-yaml-clib; # added 2021-11-01
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40c1e29a051a..119600cd1428 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16121,8 +16121,6 @@ self: super: with self; {
 
   rtslib-fb = callPackage ../development/python-modules/rtslib-fb { };
 
-  rtsp-to-webrtc = callPackage ../development/python-modules/rtsp-to-webrtc { };
-
   ruamel-base = callPackage ../development/python-modules/ruamel-base { };
 
   ruamel-yaml = callPackage ../development/python-modules/ruamel-yaml { };
