From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/43] python3Packages.shiboken2: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:28:17 +0000
Message-ID: <481332.patch.696bc004c4b7@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/696bc004c4b759f3b0daf7b1dfa607868859a78b
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shiboken2/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/shiboken2/default.nix b/pkgs/development/python-modules/shiboken2/default.nix
index 314c89c4da1a..998e04cc03fc 100644
--- a/pkgs/development/python-modules/shiboken2/default.nix
+++ b/pkgs/development/python-modules/shiboken2/default.nix
@@ -5,7 +5,6 @@
   pyside2,
   cmake,
   qt5,
-  libxcrypt,
   llvmPackages,
 }:
 
@@ -48,12 +47,7 @@ stdenv.mkDerivation {
     python.pkgs.setuptools
     qt5.qtbase
     qt5.qtxmlpatterns
-  ]
-  ++ (lib.optionals (python.pythonOlder "3.9") [
-    # see similar issue: 202262
-    # libxcrypt is required for crypt.h for building older python modules
-    libxcrypt
-  ]);
+  ];
 
   cmakeFlags = [ "-DBUILD_TESTS=OFF" ];
 
