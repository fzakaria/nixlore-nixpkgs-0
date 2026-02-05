From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] acltoolkit: migrate to finalAttrs
Date: Thu, 05 Feb 2026 15:55:11 +0000
Message-ID: <487310.patch.10c05ee10494@nixpkgs.nixlore.dev>
In-Reply-To: <487310@nixpkgs.nixlore.dev>
References: <487310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487310/commits/10c05ee10494b4bb06d1560d3658c0163a432daa
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acltoolkit/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ac/acltoolkit/package.nix b/pkgs/by-name/ac/acltoolkit/package.nix
index 1988da37dd21..835995193872 100644
--- a/pkgs/by-name/ac/acltoolkit/package.nix
+++ b/pkgs/by-name/ac/acltoolkit/package.nix
@@ -4,16 +4,15 @@
   fetchFromGitHub,
 }:
 
-python3Packages.buildPythonPackage {
+python3Packages.buildPythonPackage (finalAttrs: {
   pname = "acltoolkit";
   version = "0.2.2-unstable-2023-02-03";
   pyproject = true;
 
-  build-system = with python3Packages; [ setuptools ];
-
   src = fetchFromGitHub {
     owner = "zblurx";
     repo = "acltoolkit";
+    # https://github.com/zblurx/acltoolkit/issues/6
     rev = "a5219946aa445c0a3b4a406baea67b33f78bca7c";
     hash = "sha256-97cbkGyIkq2Pk1hydMcViXWoh+Ipi3m0YvEYiaV4zcM=";
   };
@@ -23,6 +22,8 @@ python3Packages.buildPythonPackage {
     sed -i -e "s/==[0-9.]*//" setup.py
   '';
 
+  build-system = with python3Packages; [ setuptools ];
+
   dependencies = with python3Packages; [
     asn1crypto
     dnspython
@@ -35,15 +36,13 @@ python3Packages.buildPythonPackage {
   # Project has no tests
   doCheck = false;
 
-  pythonImportsCheck = [
-    "acltoolkit"
-  ];
+  pythonImportsCheck = [ "acltoolkit" ];
 
   meta = {
     description = "ACL abuse swiss-knife";
-    mainProgram = "acltoolkit";
     homepage = "https://github.com/zblurx/acltoolkit";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "acltoolkit";
   };
-}
+})
