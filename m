From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.incomfort-client: modernize
Date: Tue, 25 Nov 2025 10:41:17 +0000
Message-ID: <464881.patch.abc0c2c01256@nixpkgs.nixlore.dev>
In-Reply-To: <464881@nixpkgs.nixlore.dev>
References: <464881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464881/commits/abc0c2c01256d8385cea3a461c8cc1693e3eed49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/incomfort-client/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/incomfort-client/default.nix b/pkgs/development/python-modules/incomfort-client/default.nix
index 69cb8fa00f5c..a90140df6d77 100644
--- a/pkgs/development/python-modules/incomfort-client/default.nix
+++ b/pkgs/development/python-modules/incomfort-client/default.nix
@@ -6,7 +6,6 @@
   fetchFromGitHub,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
   poetry-core,
   setuptools,
 }:
@@ -16,8 +15,6 @@ buildPythonPackage rec {
   version = "0.6.10";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "zxdavb";
     repo = "incomfort-client";
@@ -41,7 +38,7 @@ buildPythonPackage rec {
     description = "Python module to poll Intergas boilers via a Lan2RF gateway";
     homepage = "https://github.com/zxdavb/incomfort-client";
     changelog = "https://github.com/jbouwh/incomfort-client/releases/tag/${src.tag}";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
