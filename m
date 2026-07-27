From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-docker-tools: 3.1.9 -> 3.1.10
Date: Mon, 27 Jul 2026 05:02:34 +0000
Message-ID: <546178.patch.e7f115faa201@nixpkgs.nixlore.dev>
In-Reply-To: <546178@nixpkgs.nixlore.dev>
References: <546178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546178/commits/e7f115faa20194c87e8d701eca3af16a0e4cc7e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-docker-tools/default.nix  | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-docker-tools/default.nix b/pkgs/development/python-modules/pytest-docker-tools/default.nix
index 69d78aabf139..1964dc110832 100644
--- a/pkgs/development/python-modules/pytest-docker-tools/default.nix
+++ b/pkgs/development/python-modules/pytest-docker-tools/default.nix
@@ -4,20 +4,19 @@
   docker,
   fetchFromGitHub,
   pytest,
-  pytestCheckHook,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytest-docker-tools";
-  version = "3.1.9";
+  version = "3.1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Jc2k";
     repo = "pytest-docker-tools";
-    tag = "v${version}";
-    hash = "sha256-WYfgO7Ch1hCj9cE43jgI+2JEwDOzNvuMtkVV3PdMiBs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-P2aga2Wz6CtXGESHWxyFGJfw3gjMsxwzP1edCHDdsD4=";
   };
 
   build-system = [ setuptools ];
@@ -34,8 +33,8 @@ buildPythonPackage rec {
   meta = {
     description = "Opionated helpers for creating py.test fixtures for Docker integration and smoke testing environments";
     homepage = "https://github.com/Jc2k/pytest-docker-tools";
-    changelog = "https://github.com/Jc2k/pytest-docker-tools/releases/tag/${version}";
+    changelog = "https://github.com/Jc2k/pytest-docker-tools/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
