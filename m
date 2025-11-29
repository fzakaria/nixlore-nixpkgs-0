From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.easy-thumbnails: add optional-dependencies
Date: Sat, 29 Nov 2025 19:46:02 +0000
Message-ID: <466353.patch.a83361d3d9c3@nixpkgs.nixlore.dev>
In-Reply-To: <466353@nixpkgs.nixlore.dev>
References: <466353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466353/commits/a83361d3d9c3266eded36015971878f3846853cf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/easy-thumbnails/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/easy-thumbnails/default.nix b/pkgs/development/python-modules/easy-thumbnails/default.nix
index fdf598660a65..ede2bfedfc46 100644
--- a/pkgs/development/python-modules/easy-thumbnails/default.nix
+++ b/pkgs/development/python-modules/easy-thumbnails/default.nix
@@ -41,6 +41,9 @@ buildPythonPackage rec {
   dependencies = [
     django
     pillow
+  ];
+
+  optional-dependencies.svg = [
     reportlab
     svglib
   ];
@@ -48,7 +51,8 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-django
-  ];
+  ]
+  ++ lib.concatAttrValues optional-dependencies;
 
   checkInputs = [ testfixtures ];
 
