From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-review: switch to pyproject
Date: Fri, 22 May 2026 03:27:52 +0000
Message-ID: <522900.patch.ac4bcc86a01f@nixpkgs.nixlore.dev>
In-Reply-To: <522900@nixpkgs.nixlore.dev>
References: <522900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522900/commits/ac4bcc86a01f81a2b58eb412411f1000317aebfc
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-review/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-review/package.nix b/pkgs/by-name/gi/git-review/package.nix
index 4e4ec082770c..089452aad819 100644
--- a/pkgs/by-name/gi/git-review/package.nix
+++ b/pkgs/by-name/gi/git-review/package.nix
@@ -8,7 +8,7 @@
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "git-review";
   version = "2.5.0";
-  format = "setuptools";
+  pyproject = true;
 
   # Manually set version because pbr wants to get it from the git
   # upstream repository (and we are installing from tarball instead)
@@ -26,7 +26,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "man"
   ];
 
-  nativeBuildInputs = with python3Packages; [
+  build-system = with python3Packages; [
+    setuptools
     pbr
   ];
 
