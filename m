From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parsedmarc: 9.0.10 -> 9.5.4
Date: Thu, 26 Mar 2026 16:46:42 +0000
Message-ID: <503789.patch.c2ea54b35e40@nixpkgs.nixlore.dev>
In-Reply-To: <503789@nixpkgs.nixlore.dev>
References: <503789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503789/commits/c2ea54b35e40d2e5f63b95c1e44d01b81c1ac133
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/domainaware/parsedmarc/compare/9.0.10...9.5.4

Changelog: https://github.com/domainaware/parsedmarc/blob/9.5.4/CHANGELOG.md
---
 .../python-modules/parsedmarc/default.nix         | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
index 377a6ff634fe..dc770a694ecf 100644
--- a/pkgs/development/python-modules/parsedmarc/default.nix
+++ b/pkgs/development/python-modules/parsedmarc/default.nix
@@ -13,7 +13,6 @@
   boto3,
   dateparser,
   dnspython,
-  elastic-transport,
   elasticsearch-dsl,
   elasticsearch,
   expiringdict,
@@ -32,8 +31,10 @@
   opensearch-py,
   publicsuffixlist,
   pygelf,
+  pyyaml,
   requests,
   tqdm,
+  urllib3,
   xmltodict,
 
   # test
@@ -48,16 +49,21 @@ let
 in
 buildPythonPackage rec {
   pname = "parsedmarc";
-  version = "9.0.10";
+  version = "9.5.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "domainaware";
     repo = "parsedmarc";
     tag = version;
-    hash = "sha256-FrLqR9YTZ75YQDWKdFCVTYiY3wTj0OlKSvMukDwDiHs=";
+    hash = "sha256-Di4ykujzBow1woG0UsH6S1eDu+nuQ8/r6RXcMKLdDF4=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'requires_python = ">=3.10,<3.15"' ""
+  '';
+
   build-system = [
     hatchling
   ];
@@ -73,7 +79,6 @@ buildPythonPackage rec {
     boto3
     dateparser
     dnspython
-    elastic-transport
     elasticsearch
     elasticsearch-dsl
     expiringdict
@@ -91,8 +96,10 @@ buildPythonPackage rec {
     opensearch-py
     publicsuffixlist
     pygelf
+    pyyaml
     requests
     tqdm
+    urllib3
     xmltodict
   ];
 
