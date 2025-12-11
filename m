From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.selectolax: 0.4.4 -> 0.4.6
Date: Thu, 11 Dec 2025 06:20:07 +0000
Message-ID: <469820.patch.d020120210d4@nixpkgs.nixlore.dev>
In-Reply-To: <469820@nixpkgs.nixlore.dev>
References: <469820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469820/commits/d020120210d4210d9aab41c9fd9341d4110c30f2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5a3fccba819454c96a6a9ae0394a8945ef037a83)
---
 .../python-modules/selectolax/default.nix         | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/selectolax/default.nix b/pkgs/development/python-modules/selectolax/default.nix
index dd93bda958e2..0578b3e26485 100644
--- a/pkgs/development/python-modules/selectolax/default.nix
+++ b/pkgs/development/python-modules/selectolax/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "selectolax";
-  version = "0.4.4";
+  version = "0.4.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rushter";
     repo = "selectolax";
     tag = "v${version}";
-    hash = "sha256-Et4v105XW06uvzzwic2tBft8ljDurTWIiuKPjCXJbx8=";
+    hash = "sha256-gOuuDzbVP5B72e4YHVGw942k2aqrNb/l4eB8DhsnHi8=";
   };
 
   patches = [
@@ -36,16 +36,7 @@ buildPythonPackage rec {
 
   buildInputs = [
     modest
-    (lexbor.overrideAttrs (finalAttrs: {
-      version = "0-unstable-2025-11-24";
-      src = fetchFromGitHub {
-        owner = "lexbor";
-        repo = "lexbor";
-        rev = "7d726f1bed2f489e79751496c584304e6859ee1b";
-        hash = "sha256-vLP/YJWu1Z2kiT0sFLcMPjzMJHJe457oyPTIsxafTfc=";
-      };
-      meta.changelog = "https://github.com/lexbor/lexbor/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    }))
+    lexbor
   ];
 
   nativeCheckInputs = [
