From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/65] python3Packages.amaranth: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:18 +0000
Message-ID: <481065.patch.c04b2061cf90@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/c04b2061cf9052e9768ab79754367df56f1bb33f
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/amaranth/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/amaranth/default.nix b/pkgs/development/python-modules/amaranth/default.nix
index dbb725882385..83764d4dc228 100644
--- a/pkgs/development/python-modules/amaranth/default.nix
+++ b/pkgs/development/python-modules/amaranth/default.nix
@@ -1,14 +1,11 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   pdm-backend,
   jschon,
   pyvcd,
   jinja2,
-  importlib-resources,
-  importlib-metadata,
   git,
 
   # for tests
@@ -43,9 +40,7 @@ buildPythonPackage rec {
     jschon
     jinja2
     pyvcd
-  ]
-  ++ lib.optional (pythonOlder "3.9") importlib-resources
-  ++ lib.optional (pythonOlder "3.8") importlib-metadata;
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
