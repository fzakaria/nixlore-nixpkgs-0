From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] python3Packages.httplib2: remove superfluous pythonAtLeast
Date: Tue, 20 Jan 2026 06:52:55 +0000
Message-ID: <481858.patch.649d514ac26d@nixpkgs.nixlore.dev>
In-Reply-To: <481858@nixpkgs.nixlore.dev>
References: <481858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481858/commits/649d514ac26d0e2d64cc9701d50fa6ba83d09e1d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httplib2/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/httplib2/default.nix b/pkgs/development/python-modules/httplib2/default.nix
index ef7141fbc59d..780fff3ba1a9 100644
--- a/pkgs/development/python-modules/httplib2/default.nix
+++ b/pkgs/development/python-modules/httplib2/default.nix
@@ -11,7 +11,6 @@
   pytest-randomly,
   pytest-timeout,
   pytestCheckHook,
-  pythonAtLeast,
   six,
 }:
 
@@ -42,9 +41,6 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
-  # Don't run tests for older Pythons
-  doCheck = pythonAtLeast "3.9";
-
   disabledTests = [
     # ValueError: Unable to load PEM file.
     # https://github.com/httplib2/httplib2/issues/192#issuecomment-993165140
