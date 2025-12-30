From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mautrix: 0.20.8 -> 0.21.0
Date: Tue, 30 Dec 2025 08:56:23 +0000
Message-ID: <475256.patch.e608003fe609@nixpkgs.nixlore.dev>
In-Reply-To: <475256@nixpkgs.nixlore.dev>
References: <475256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475256/commits/e608003fe60907f586f961ae0a270d62010e935c
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/mautrix/default.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/mautrix/default.nix b/pkgs/development/python-modules/mautrix/default.nix
index b4cf17e735d5..56ae30d0f0ae 100644
--- a/pkgs/development/python-modules/mautrix/default.nix
+++ b/pkgs/development/python-modules/mautrix/default.nix
@@ -13,20 +13,20 @@
   python-olm,
   unpaddedbase64,
   pycryptodome,
+  base58,
   # check deps
   pytestCheckHook,
   pytest-asyncio,
   aiosqlite,
   asyncpg,
   ruamel-yaml,
-  fetchpatch,
 
   withOlm ? false,
 }:
 
 buildPythonPackage rec {
   pname = "mautrix";
-  version = "0.20.8";
+  version = "0.21.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -35,16 +35,9 @@ buildPythonPackage rec {
     owner = "mautrix";
     repo = "python";
     tag = "v${version}";
-    hash = "sha256-giK8JZ6nzsA8SV6CzDNEbJmbwDju9t6fLJr/oXNjvKs=";
+    hash = "sha256-4nEjKIWzXd0e/cLL4py9SS+/YIcGHq2f+cCTEY2ENmE=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/mautrix/python/commit/0349445bd6992ac8f294582e85c3f61ce5c863b3.patch";
-      hash = "sha256-JYuFuzdwnyOdnxWg094uVKcaGza6I6hNUXUp75msRTI=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -60,6 +53,7 @@ buildPythonPackage rec {
       python-olm
       unpaddedbase64
       pycryptodome
+      base58
     ];
   };
 
