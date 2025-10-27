From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.remi: don't make legacy-cgi optional
Date: Mon, 27 Oct 2025 16:28:50 +0000
Message-ID: <456237.patch.19f7589a8b38@nixpkgs.nixlore.dev>
In-Reply-To: <456237@nixpkgs.nixlore.dev>
References: <456237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456237/commits/19f7589a8b3811cecb4ef6187a777829df06b2cf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's null anyway on Python 3.12 and below.
---
 pkgs/development/python-modules/remi/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/remi/default.nix b/pkgs/development/python-modules/remi/default.nix
index 1e55434b8f9d..0db323c1c46a 100644
--- a/pkgs/development/python-modules/remi/default.nix
+++ b/pkgs/development/python-modules/remi/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   setuptools,
   pytestCheckHook,
   matplotlib,
@@ -47,8 +46,6 @@ buildPythonPackage rec {
 
   dependencies = [
     setuptools # pkg_resources is referenced at runtime
-  ]
-  ++ lib.optionals (!pythonOlder "3.13") [
     legacy-cgi
   ];
 
