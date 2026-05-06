From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/73] python3Packages.bring-api: 1.1.1 -> 1.1.2
Date: Wed, 06 May 2026 16:41:51 +0000
Message-ID: <517365.patch.f5ef356b1524@nixpkgs.nixlore.dev>
In-Reply-To: <517365@nixpkgs.nixlore.dev>
References: <517365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517365/commits/f5ef356b15242e15a9857532e72789eb92cb625c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/miaucl/bring-api/compare/1.1.1...1.1.2

Changelog: https://github.com/miaucl/bring-api/releases/tag/1.1.2
---
 .../python-modules/bring-api/default.nix         | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/bring-api/default.nix b/pkgs/development/python-modules/bring-api/default.nix
index d2e61e91f91d..25de8154f0ca 100644
--- a/pkgs/development/python-modules/bring-api/default.nix
+++ b/pkgs/development/python-modules/bring-api/default.nix
@@ -11,28 +11,24 @@
   python-dotenv,
   setuptools,
   syrupy,
-  yarl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "bring-api";
-  version = "1.1.1";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "miaucl";
     repo = "bring-api";
-    tag = version;
-    hash = "sha256-BslU1ekbQIZh1f1zRYXbZdbOepB2+NWIuWZI4L/oxSg=";
+    tag = finalAttrs.version;
+    hash = "sha256-EwOb+AkjpJSpINFmfWNDqRPF7MDpwDa0LK3LFj7U/sY=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    # https://github.com/miaucl/bring-api/blob/1.0.0/requirements.txt
-    # pyproject.toml is out of sync
     aiohttp
-    yarl
     mashumaro
     orjson
   ];
@@ -50,8 +46,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module to access the Bring! shopping lists API";
     homepage = "https://github.com/miaucl/bring-api";
-    changelog = "https://github.com/miaucl/bring-api/releases/tag/${src.tag}";
+    changelog = "https://github.com/miaucl/bring-api/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
