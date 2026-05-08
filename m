From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/39] airlift: switch to python3Packages set from python3.pkgs
Date: Fri, 08 May 2026 15:49:44 +0000
Message-ID: <518115.patch.92ec00359744@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115/commits/92ec003597443f1655781779ed243616c5a2a876
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airlift/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ai/airlift/package.nix b/pkgs/by-name/ai/airlift/package.nix
index 91b2b32e0d73..15018ce4070c 100644
--- a/pkgs/by-name/ai/airlift/package.nix
+++ b/pkgs/by-name/ai/airlift/package.nix
@@ -1,13 +1,13 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchPypi,
   kubernetes-helm,
   kind,
   docker,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
 
   pname = "airlift";
   pyproject = true;
@@ -27,7 +27,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    python3.pkgs.poetry-core
+    python3Packages.poetry-core
   ];
 
   buildInputs = [
@@ -36,7 +36,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     docker
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  propagatedBuildInputs = with python3Packages; [
     halo
     pyyaml
     hiyapyco
