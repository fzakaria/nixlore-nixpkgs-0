From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.tkinter: mark broken
Date: Sat, 11 Oct 2025 03:35:53 +0000
Message-ID: <450886.patch.2c574b9c4c6f@nixpkgs.nixlore.dev>
In-Reply-To: <450886@nixpkgs.nixlore.dev>
References: <450886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450886/commits/2c574b9c4c6f97074c24d4019cf1279a5613134b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to build with

    fatal error: tommath.h: No such file or directory
---
 pkgs/development/python-modules/tkinter/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
index afc6d765a498..7933c994356a 100644
--- a/pkgs/development/python-modules/tkinter/default.nix
+++ b/pkgs/development/python-modules/tkinter/default.nix
@@ -86,6 +86,7 @@ buildPythonPackage {
   pythonImportsCheck = [ "tkinter" ];
 
   meta = {
+    broken = pythonOlder "3.12"; # tommath.h: No such file or directory
     # Based on first sentence from https://docs.python.org/3/library/tkinter.html
     description = "Standard Python interface to the Tcl/Tk GUI toolkit";
     longDescription = ''
