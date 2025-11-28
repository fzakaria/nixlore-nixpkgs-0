From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.selectolax: 0.4.3 -> 0.4.4
Date: Fri, 28 Nov 2025 13:29:31 +0000
Message-ID: <465943.patch.0138c5c17d6b@nixpkgs.nixlore.dev>
In-Reply-To: <465943@nixpkgs.nixlore.dev>
References: <465943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465943/commits/0138c5c17d6bec041702ea7fa49223f0e0689c5b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9907cb4fd357400087950df7270191a442b47429)
---
 .../python-modules/selectolax/default.nix         | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/selectolax/default.nix b/pkgs/development/python-modules/selectolax/default.nix
index d85ce3e620be..dd93bda958e2 100644
--- a/pkgs/development/python-modules/selectolax/default.nix
+++ b/pkgs/development/python-modules/selectolax/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "selectolax";
-  version = "0.4.3";
+  version = "0.4.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rushter";
     repo = "selectolax";
     tag = "v${version}";
-    hash = "sha256-1xoHMQzoO0NYi5gJsV++Ngvkaf/O3U14nYkJLvzzbrQ=";
+    hash = "sha256-Et4v105XW06uvzzwic2tBft8ljDurTWIiuKPjCXJbx8=";
   };
 
   patches = [
@@ -36,7 +36,16 @@ buildPythonPackage rec {
 
   buildInputs = [
     modest
-    lexbor
+    (lexbor.overrideAttrs (finalAttrs: {
+      version = "0-unstable-2025-11-24";
+      src = fetchFromGitHub {
+        owner = "lexbor";
+        repo = "lexbor";
+        rev = "7d726f1bed2f489e79751496c584304e6859ee1b";
+        hash = "sha256-vLP/YJWu1Z2kiT0sFLcMPjzMJHJe457oyPTIsxafTfc=";
+      };
+      meta.changelog = "https://github.com/lexbor/lexbor/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    }))
   ];
 
   nativeCheckInputs = [
