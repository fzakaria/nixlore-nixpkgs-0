From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Revert "python313Packages.fs: pin to setuptools_80"
Date: Sun, 12 Jul 2026 18:51:41 +0000
Message-ID: <541148.patch.1b844a8e744e@nixpkgs.nixlore.dev>
In-Reply-To: <541148@nixpkgs.nixlore.dev>
References: <541148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541148/commits/1b844a8e744ea2be7eeb22c6124ae6825fd475dd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 6c81b30e2cd1aa5d76191ae549726cfc4cc31ae1 because
versioned attributes are not allowed in `dependencies`.
This lead to two versions of setuptools in bentoml's closure.
---
 pkgs/development/python-modules/fs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fs/default.nix b/pkgs/development/python-modules/fs/default.nix
index c579ac186a6e..44715f97f82d 100644
--- a/pkgs/development/python-modules/fs/default.nix
+++ b/pkgs/development/python-modules/fs/default.nix
@@ -12,7 +12,7 @@
   pytestCheckHook,
   pythonAtLeast,
   pytz,
-  setuptools_80,
+  setuptools,
   six,
 }:
 
@@ -35,10 +35,10 @@ buildPythonPackage rec {
       --replace ThreadedTestFTPd FtpdThreadWrapper
   '';
 
-  build-system = [ setuptools_80 ];
+  build-system = [ setuptools ];
 
   dependencies = [
-    setuptools_80
+    setuptools
     six
     appdirs
     pytz
