From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] python3Packages.xkcdpass: remove superfluous pythonAtLeast
Date: Tue, 20 Jan 2026 06:52:47 +0000
Message-ID: <481858.patch.914c1131da2d@nixpkgs.nixlore.dev>
In-Reply-To: <481858@nixpkgs.nixlore.dev>
References: <481858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481858/commits/914c1131da2d8dd7df53f880f4ae1b511524835d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xkcdpass/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xkcdpass/default.nix b/pkgs/development/python-modules/xkcdpass/default.nix
index 540cc0ebad58..95b2442a3f3c 100644
--- a/pkgs/development/python-modules/xkcdpass/default.nix
+++ b/pkgs/development/python-modules/xkcdpass/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   installShellFiles,
   pytestCheckHook,
-  pythonAtLeast,
   setuptools,
 }:
 
@@ -26,7 +25,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "xkcdpass" ];
 
-  disabledTests = lib.optionals (pythonAtLeast "3.10") [
+  disabledTests = [
     # https://github.com/redacted/XKCD-password-generator/issues/138
     "test_entropy_printout_valid_input"
   ];
