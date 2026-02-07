From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiovban: 0.6.2 -> 0.7.0
Date: Sat, 07 Feb 2026 17:15:00 +0000
Message-ID: <488015.patch.bb60f3dbe2cd@nixpkgs.nixlore.dev>
In-Reply-To: <488015@nixpkgs.nixlore.dev>
References: <488015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488015/commits/bb60f3dbe2cd9acf826125f9133cd2550f537ae6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wmbest2/aiovban/releases/tag/v0.7.0
---
 pkgs/by-name/mu/music-assistant/package.nix         |  1 -
 pkgs/development/python-modules/aiovban/default.nix | 12 ++++++------
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 288674181bd3..26783526f7eb 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -101,7 +101,6 @@ python.pkgs.buildPythonApplication rec {
   pythonRelaxDeps = [
     "aiohttp"
     "aiosqlite"
-    "aiovban" # PyPi and GitHub versioning is out of sync
     "certifi"
     "colorlog"
     "cryptography"
diff --git a/pkgs/development/python-modules/aiovban/default.nix b/pkgs/development/python-modules/aiovban/default.nix
index 729f3aa3e884..67440599968d 100644
--- a/pkgs/development/python-modules/aiovban/default.nix
+++ b/pkgs/development/python-modules/aiovban/default.nix
@@ -7,17 +7,16 @@
   music-assistant,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "aiovban";
-  version = "0.6.2";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wmbest2";
     repo = "aiovban";
-    # https://github.com/wmbest2/aiovban/issues/2
-    rev = "cdcf1ef3328493e600b4e8725a6071c0d180b36a";
-    hash = "sha256-w+pA3225mdPms/PpnJYKZYe6YHn0WMf83LupExgjJZ8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0mhpmpsV0zSOWbhrPF9bfR9xAtJe6X57guWDZWMH6f0=";
   };
 
   build-system = [ setuptools ];
@@ -29,9 +28,10 @@ buildPythonPackage {
   ];
 
   meta = {
+    changelog = "https://github.com/wmbest2/aiovban/releases/tag/${finalAttrs.src.tag}";
     description = "Asyncio VBAN Protocol Wrapper";
     homepage = "https://github.com/wmbest2/aiovban";
     license = lib.licenses.mit;
     inherit (music-assistant.meta) maintainers;
   };
-}
+})
