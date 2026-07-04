From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python3Packages.pyomie: 1.1.1 -> 1.1.3
Date: Sat, 04 Jul 2026 22:50:26 +0000
Message-ID: <538525.patch.62df2853f9f2@nixpkgs.nixlore.dev>
In-Reply-To: <538525@nixpkgs.nixlore.dev>
References: <538525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538525/commits/62df2853f9f279916310509c85e1231d0c770bf1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/luuuis/pyomie/releases/tag/v1.1.3
---
 pkgs/development/python-modules/pyomie/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyomie/default.nix b/pkgs/development/python-modules/pyomie/default.nix
index 3709034e38d2..5c4e69d73407 100644
--- a/pkgs/development/python-modules/pyomie/default.nix
+++ b/pkgs/development/python-modules/pyomie/default.nix
@@ -15,19 +15,22 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyomie";
-  version = "1.1.1";
+  version = "1.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "luuuis";
     repo = "pyomie";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BOaOClTXeoRxWb2aJKN6+lQRCLAShvHPXsUZBbH0mno=";
+    hash = "sha256-gsCPqKBzQ0nA47WT30PesGuJ4/jicYsFXl04KQ8H/KQ=";
   };
 
   build-system = [ poetry-core ];
 
-  pythonRelaxDeps = [ "typer" ];
+  pythonRelaxDeps = [
+    "click"
+    "typer"
+  ];
 
   dependencies = [
     aiohttp
