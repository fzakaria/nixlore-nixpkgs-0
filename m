From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-archive-all: switch to pyproject
Date: Fri, 22 May 2026 00:32:35 +0000
Message-ID: <522851.patch.8c0ea07af98c@nixpkgs.nixlore.dev>
In-Reply-To: <522851@nixpkgs.nixlore.dev>
References: <522851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522851/commits/8c0ea07af98c2672eefcd08615e57f4e1638ab5b
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-archive-all/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-archive-all/package.nix b/pkgs/by-name/gi/git-archive-all/package.nix
index faeb14739afa..6cff8cfdabd4 100644
--- a/pkgs/by-name/gi/git-archive-all/package.nix
+++ b/pkgs/by-name/gi/git-archive-all/package.nix
@@ -8,7 +8,7 @@
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "git-archive-all";
   version = "1.23.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kentzo";
@@ -33,6 +33,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace "import pycodestyle" ""
   '';
 
+  build-system = [ python3Packages.setuptools ];
+
   nativeCheckInputs = [
     git
   ];
