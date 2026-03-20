From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lox: fix build
Date: Fri, 20 Mar 2026 00:05:02 +0000
Message-ID: <501465.patch.86941b38b8b5@nixpkgs.nixlore.dev>
In-Reply-To: <501465@nixpkgs.nixlore.dev>
References: <501465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501465/commits/86941b38b8b5f4582ed0cac5b50787d4726aa1e1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lox/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/lox/default.nix b/pkgs/development/python-modules/lox/default.nix
index bdbd10cd637c..d8db86940363 100644
--- a/pkgs/development/python-modules/lox/default.nix
+++ b/pkgs/development/python-modules/lox/default.nix
@@ -26,11 +26,6 @@ buildPythonPackage rec {
 
   dependencies = [ pathos ];
 
-  # setup.py requires pytest-runner for setuptools, which is wrong
-  postPatch = ''
-    substituteInPlace setup.py --replace-fail '"pytest-runner",' ""
-  '';
-
   pythonImportsCheck = [ "lox" ];
 
   disabledTests = [
