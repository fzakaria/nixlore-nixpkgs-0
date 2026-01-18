From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/43] python3Packages.cssutils: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:27:57 +0000
Message-ID: <481332.patch.10190dcf218b@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/10190dcf218bb0de8b55603d7ec20f3cb817a511
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cssutils/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cssutils/default.nix b/pkgs/development/python-modules/cssutils/default.nix
index 5ee348f77dd1..1cc7266a5e85 100644
--- a/pkgs/development/python-modules/cssutils/default.nix
+++ b/pkgs/development/python-modules/cssutils/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   setuptools-scm,
   more-itertools,
@@ -10,7 +9,6 @@
   lxml,
   mock,
   pytestCheckHook,
-  importlib-resources,
 }:
 
 buildPythonPackage rec {
@@ -35,8 +33,7 @@ buildPythonPackage rec {
     lxml
     mock
     pytestCheckHook
-  ]
-  ++ lib.optionals (pythonOlder "3.9") [ importlib-resources ];
+  ];
 
   disabledTests = [
     # access network
