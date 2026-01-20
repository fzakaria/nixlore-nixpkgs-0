From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] python3Packages.pypass: remove superfluous pythonAtLeast
Date: Tue, 20 Jan 2026 06:52:58 +0000
Message-ID: <481858.patch.dfd04aefaa32@nixpkgs.nixlore.dev>
In-Reply-To: <481858@nixpkgs.nixlore.dev>
References: <481858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481858/commits/dfd04aefaa326d79d6fcdf9df0c9fb736f63a599
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypass/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pypass/default.nix b/pkgs/development/python-modules/pypass/default.nix
index ad8e17fc8bee..4e952df17c52 100644
--- a/pkgs/development/python-modules/pypass/default.nix
+++ b/pkgs/development/python-modules/pypass/default.nix
@@ -10,7 +10,6 @@
   gnupg,
   pbr,
   pexpect,
-  pythonAtLeast,
   pytestCheckHook,
   setuptools,
   replaceVars,
@@ -41,8 +40,7 @@ buildPythonPackage rec {
     })
   ];
 
-  # Remove enum34 requirement if Python >= 3.4
-  pythonRemoveDeps = lib.optionals (pythonAtLeast "3.4") [
+  pythonRemoveDeps = [
     "enum34"
   ];
 
