From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.besen: 0.4.7 -> 0.6.1
Date: Fri, 06 Nov 2026 01:24:41 +0000
Message-ID: <583840.patch.0132161d9086@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/0132161d90865d31439d9026cf6b5c068fd56f5d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/moryoav/py-besen/releases/tag/v0.6.1
---
 .../python-modules/besen/default.nix          | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/besen/default.nix b/pkgs/development/python-modules/besen/default.nix
index 445cdbc6dc39..8dca4e4e7347 100644
--- a/pkgs/development/python-modules/besen/default.nix
+++ b/pkgs/development/python-modules/besen/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "besen";
-  version = "0.4.7";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "moryoav";
-    repo = "besen";
-    tag = "library-v${finalAttrs.version}";
-    hash = "sha256-qXvp0tP+KoSdm+Hbq+TAFodvEJK8M0x1YrZiMYv5CPY=";
+    repo = "py-besen";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wj525BEtN/1nG7hKzGBQB1v+npgPg4FSTPvWNMN5mFw=";
   };
 
   build-system = [ setuptools ];
@@ -29,19 +29,12 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
-  preCheck = ''
-    # specific to the custom component tests
-    rm tests/conftest.py
-  '';
-
-  enabledTestPaths = [ "tests/library" ];
-
   pythonImportsCheck = [ "besen" ];
 
   meta = {
     description = "Async Python client for Besen EV chargers over BLE";
-    homepage = "https://github.com/moryoav/besen";
-    changelog = "https://github.com/moryoav/besen/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/moryoav/py-besen";
+    changelog = "https://github.com/moryoav/py-besen/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.jamiemagee ];
   };
