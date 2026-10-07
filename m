From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python3Packages.monarchmoneycommunity: 1.5.2 -> 1.6.0
Date: Wed, 07 Oct 2026 16:29:37 +0000
Message-ID: <571402.patch.1bb9a4807dbf@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/1bb9a4807dbfbb828bca22deb6489ae87243a48a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bradleyseanf/monarchmoneycommunity/releases/tag/v1.6.0
---
 .../python-modules/monarchmoneycommunity/default.nix   | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/monarchmoneycommunity/default.nix b/pkgs/development/python-modules/monarchmoneycommunity/default.nix
index b6b7bb9f1e3b..ed767933575d 100644
--- a/pkgs/development/python-modules/monarchmoneycommunity/default.nix
+++ b/pkgs/development/python-modules/monarchmoneycommunity/default.nix
@@ -6,19 +6,20 @@
   aiohttp,
   gql,
   oathtool,
+  gitMinimal,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "monarchmoneycommunity";
-  version = "1.5.2";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bradleyseanf";
     repo = "monarchmoneycommunity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZGnKzg7HNCrM0ZOeKuhvwyw4vm7P11R8OjdcDayXquw=";
+    hash = "sha256-Xy/Qk0lbr/RGRpQy4B88mN8iyxp2ONh9yknVRmaANuY=";
   };
 
   build-system = [ setuptools ];
@@ -29,7 +30,10 @@ buildPythonPackage (finalAttrs: {
     oathtool
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    gitMinimal
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "monarchmoney" ];
 
