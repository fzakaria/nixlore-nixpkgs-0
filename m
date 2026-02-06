From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] python3Packages.evohome-async: 1.0.6 -> 1.1.3
Date: Fri, 06 Feb 2026 23:06:30 +0000
Message-ID: <487789.patch.ac8dfa0b156a@nixpkgs.nixlore.dev>
In-Reply-To: <487789@nixpkgs.nixlore.dev>
References: <487789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487789/commits/ac8dfa0b156a37f6b28f3b57ed54a3e572afbdf0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zxdavb/evohome-async/releases/tag/v1.1.3
---
 .../python-modules/evohome-async/default.nix       | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/evohome-async/default.nix b/pkgs/development/python-modules/evohome-async/default.nix
index 21be48298c5e..8fcb74b42eee 100644
--- a/pkgs/development/python-modules/evohome-async/default.nix
+++ b/pkgs/development/python-modules/evohome-async/default.nix
@@ -18,9 +18,9 @@
   voluptuous,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "evohome-async";
-  version = "1.0.6";
+  version = "1.1.3";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -28,8 +28,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "zxdavb";
     repo = "evohome-async";
-    tag = version;
-    hash = "sha256-8oeW6NWqYcZF+s2kRfeoVAp8JBbuDn+NQ0RU6nxVTAc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Xc5GWbKqgcIIHKBvcAIS8zL9rZeEDEkwHOhhUdnImbE=";
   };
 
   build-system = [ hatchling ];
@@ -56,16 +56,16 @@ buildPythonPackage rec {
     pyyaml
     syrupy
   ]
-  ++ optional-dependencies.cli;
+  ++ finalAttrs.passthru.optional-dependencies.cli;
 
   pythonImportsCheck = [ "evohomeasync2" ];
 
   meta = {
     description = "Python client for connecting to Honeywell's TCC RESTful API";
     homepage = "https://github.com/zxdavb/evohome-async";
-    changelog = "https://github.com/zxdavb/evohome-async/releases/tag/${version}";
+    changelog = "https://github.com/zxdavb/evohome-async/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "evo-client";
   };
-}
+})
