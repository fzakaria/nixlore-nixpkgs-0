From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] python3Packages.soco: use finalAttrs, add optional-dependencies
Date: Fri, 31 Jul 2026 10:02:28 +0000
Message-ID: <547702.patch.5e88fe6e88ee@nixpkgs.nixlore.dev>
In-Reply-To: <547702@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702/commits/5e88fe6e88eea08e1349657d2fa4cc50419dc297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/soco/default.nix            | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/soco/default.nix b/pkgs/development/python-modules/soco/default.nix
index 136781bba804..9a79fa651032 100644
--- a/pkgs/development/python-modules/soco/default.nix
+++ b/pkgs/development/python-modules/soco/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aiohttp,
   appdirs,
   buildPythonPackage,
   fetchFromGitHub,
@@ -7,6 +8,7 @@
   ifaddr,
   lxml,
   mock,
+  pytest-asyncio,
   pytestCheckHook,
   requests,
   requests-mock,
@@ -14,7 +16,7 @@
   xmltodict,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "soco";
   version = "0.31.2";
   pyproject = true;
@@ -22,7 +24,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "SoCo";
     repo = "SoCo";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-TCnKzAOrpQxh8JaBkoPs2e81xUS/iQ8D/Qtt3WU9J1k=";
   };
 
@@ -36,20 +38,24 @@ buildPythonPackage rec {
     xmltodict
   ];
 
+  optional-dependencies.events_asyncio = [ aiohttp ];
+
   nativeCheckInputs = [
-    pytestCheckHook
     graphviz
     mock
+    pytest-asyncio
+    pytestCheckHook
     requests-mock
-  ];
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.events_asyncio;
 
   pythonImportsCheck = [ "soco" ];
 
   meta = {
     description = "CLI and library to control Sonos speakers";
     homepage = "http://python-soco.com/";
-    changelog = "https://github.com/SoCo/SoCo/releases/tag/${src.tag}";
+    changelog = "https://github.com/SoCo/SoCo/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ lovesegfault ];
   };
-}
+})
