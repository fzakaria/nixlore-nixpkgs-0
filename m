From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ec2-metadata: 2.17.0 -> 3.0.0
Date: Fri, 13 Feb 2026 15:21:32 +0000
Message-ID: <490138.patch.c17d0937a317@nixpkgs.nixlore.dev>
In-Reply-To: <490138@nixpkgs.nixlore.dev>
References: <490138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490138/commits/c17d0937a3175ee5e530e2a51cfd7fad8f1ac561
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ec2-metadata/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ec2-metadata/default.nix b/pkgs/development/python-modules/ec2-metadata/default.nix
index 5c38e14b2ee3..57df937f3286 100644
--- a/pkgs/development/python-modules/ec2-metadata/default.nix
+++ b/pkgs/development/python-modules/ec2-metadata/default.nix
@@ -3,18 +3,18 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
-  requests,
+  urllib3,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "ec2-metadata";
-  version = "2.17.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "ec2_metadata";
     inherit (finalAttrs) version;
-    hash = "sha256-rZilr9j09J9ojkiZ3FBSV9oyNzSHYezusPx/x9AMyQ0=";
+    hash = "sha256-EtfiaM4MsWv27cS+1VF/EPwJAGqsw8NP80IdrpC7COo=";
   };
 
   build-system = [
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
-    requests
+    urllib3
   ];
 
   pythonImportsCheck = [
@@ -35,6 +35,6 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/adamchainz/ec2-metadata/blob/${finalAttrs.version}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ _9999years ];
-    mainProgram = "ec2-metadata";
+    mainProgram = "imds";
   };
 })
