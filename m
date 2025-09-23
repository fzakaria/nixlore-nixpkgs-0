From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pytradfri: add pytest-asyncio
Date: Tue, 23 Sep 2025 07:14:52 +0000
Message-ID: <445425.patch.7e83281c02c4@nixpkgs.nixlore.dev>
In-Reply-To: <445425@nixpkgs.nixlore.dev>
References: <445425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445425/commits/7e83281c02c4f835b65c2a26c7d51b2c01678f7d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytradfri/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytradfri/default.nix b/pkgs/development/python-modules/pytradfri/default.nix
index b979daab4d2f..757ee264246e 100644
--- a/pkgs/development/python-modules/pytradfri/default.nix
+++ b/pkgs/development/python-modules/pytradfri/default.nix
@@ -6,6 +6,7 @@
   aiocoap,
   dtlssocket,
   pydantic,
+  pytest-asyncio,
   pytestCheckHook,
 }:
 
@@ -32,7 +33,11 @@ buildPythonPackage rec {
     ];
   };
 
-  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.async;
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ]
+  ++ optional-dependencies.async;
 
   pythonImportsCheck = [ "pytradfri" ];
 
