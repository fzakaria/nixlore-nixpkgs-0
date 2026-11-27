From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pylama: use gitMinimal
Date: Fri, 27 Nov 2026 05:14:18 +0000
Message-ID: <593971.patch.aadb30cd9768@nixpkgs.nixlore.dev>
In-Reply-To: <593971@nixpkgs.nixlore.dev>
References: <593971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593971/commits/aadb30cd9768734d76b7c723e9bfb18466273830
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylama/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylama/default.nix b/pkgs/development/python-modules/pylama/default.nix
index d2bdf047e04d..39ea7ba00d00 100644
--- a/pkgs/development/python-modules/pylama/default.nix
+++ b/pkgs/development/python-modules/pylama/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   replaceVars,
-  git,
+  gitMinimal,
   eradicate,
   mccabe,
   mypy,
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
 
   patches = [
     (replaceVars ./paths.patch {
-      git = "${lib.getBin git}/bin/git";
+      git = lib.getExe gitMinimal;
     })
     ./pytest-9.1-compat.patch
     ./setuptools-82-compat.patch
