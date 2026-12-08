From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mocket: use finalAttrs
Date: Tue, 08 Dec 2026 00:47:39 +0000
Message-ID: <599037.patch.e949df585fa5@nixpkgs.nixlore.dev>
In-Reply-To: <599037@nixpkgs.nixlore.dev>
References: <599037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599037/commits/e949df585fa58f63168af90f71e117cae9f937f6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mocket/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mocket/default.nix b/pkgs/development/python-modules/mocket/default.nix
index debff4a33f8c..dde07f03fa52 100644
--- a/pkgs/development/python-modules/mocket/default.nix
+++ b/pkgs/development/python-modules/mocket/default.nix
@@ -35,7 +35,7 @@
 
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mocket";
   version = "3.15.1";
   pyproject = true;
@@ -43,7 +43,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "mindflayer";
     repo = "python-mocket";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-gMvBOQEVCgDdxH4lMpofklBCfQJz6UqHev72olbNoKg=";
   };
 
@@ -77,7 +77,7 @@ buildPythonPackage rec {
     requests
     sure
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   # Skip http tests, they require network access
   env.SKIP_TRUE_HTTP = true;
@@ -102,10 +102,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "mocket" ];
 
   meta = {
-    changelog = "https://github.com/mindflayer/python-mocket/releases/tag/${version}";
+    changelog = "https://github.com/mindflayer/python-mocket/releases/tag/${finalAttrs.src.tag}";
     description = "Socket mock framework for all kinds of sockets including web-clients";
     homepage = "https://github.com/mindflayer/python-mocket";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
