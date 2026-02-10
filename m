From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.alexapy: migrate to finalAttrs
Date: Tue, 10 Feb 2026 23:11:28 +0000
Message-ID: <489239.patch.0e3a918a1cd8@nixpkgs.nixlore.dev>
In-Reply-To: <489239@nixpkgs.nixlore.dev>
References: <489239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489239/commits/0e3a918a1cd865c3bc070faeec0af0ea3552a423
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/alexapy/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/alexapy/default.nix b/pkgs/development/python-modules/alexapy/default.nix
index b8eae2109558..06a2e3485a61 100644
--- a/pkgs/development/python-modules/alexapy/default.nix
+++ b/pkgs/development/python-modules/alexapy/default.nix
@@ -16,7 +16,7 @@
   yarl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "alexapy";
   version = "1.29.16";
   pyproject = true;
@@ -24,15 +24,13 @@ buildPythonPackage rec {
   src = fetchFromGitLab {
     owner = "keatontaylor";
     repo = "alexapy";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-SjY9xl/ogs7sxYo/NrcAezLDO703XAdK4d6Vv+qvYn0=";
   };
 
   pythonRelaxDeps = [ "aiofiles" ];
 
-  build-system = [
-    poetry-core
-  ];
+  build-system = [ poetry-core ];
 
   dependencies = [
     aiofiles
@@ -56,8 +54,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python Package for controlling Alexa devices (echo dot, etc) programmatically";
     homepage = "https://gitlab.com/keatontaylor/alexapy";
-    changelog = "https://gitlab.com/keatontaylor/alexapy/-/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://gitlab.com/keatontaylor/alexapy/-/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
