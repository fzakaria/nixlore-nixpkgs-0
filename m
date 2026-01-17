From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/65] python3Packages.pipdate: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:55 +0000
Message-ID: <481065.patch.c4c7dfeb3054@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/c4c7dfeb3054413656bd795938d8c0d94c500b9d
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pipdate/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pipdate/default.nix b/pkgs/development/python-modules/pipdate/default.nix
index 3e9cd16b4b7c..313b63fcca83 100644
--- a/pkgs/development/python-modules/pipdate/default.nix
+++ b/pkgs/development/python-modules/pipdate/default.nix
@@ -3,9 +3,7 @@
   appdirs,
   buildPythonPackage,
   fetchPypi,
-  importlib-metadata,
   packaging,
-  pythonOlder,
   requests,
   rich,
   setuptools,
@@ -30,8 +28,7 @@ buildPythonPackage rec {
     requests
     rich
     setuptools
-  ]
-  ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
+  ];
 
   # Tests require network access and pythonImportsCheck requires configuration file
   doCheck = false;
