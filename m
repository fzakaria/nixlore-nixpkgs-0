From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "python311Packages.tkinter: mark broken"
Date: Sat, 11 Oct 2025 15:49:34 +0000
Message-ID: <451036.patch.4f8a51f26e97@nixpkgs.nixlore.dev>
In-Reply-To: <451036@nixpkgs.nixlore.dev>
References: <451036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451036/commits/4f8a51f26e9792d8274b7a546a03f91d8b90a50c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2c574b9c4c6f97074c24d4019cf1279a5613134b because
python311Packages.tkinter was fixed in https://github.com/NixOS/nixpkgs/pull/442184.
---
 pkgs/development/python-modules/tkinter/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
index 9918d40969c4..233b2b2b0e4a 100644
--- a/pkgs/development/python-modules/tkinter/default.nix
+++ b/pkgs/development/python-modules/tkinter/default.nix
@@ -109,7 +109,6 @@ buildPythonPackage {
   pythonImportsCheck = [ "tkinter" ];
 
   meta = {
-    broken = pythonOlder "3.12"; # tommath.h: No such file or directory
     # Based on first sentence from https://docs.python.org/3/library/tkinter.html
     description = "Standard Python interface to the Tcl/Tk GUI toolkit";
     longDescription = ''
