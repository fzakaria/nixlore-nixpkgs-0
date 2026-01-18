From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/43] python3Packages.click-odoo-contrib: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:27:56 +0000
Message-ID: <481332.patch.66fe841c4b3e@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/66fe841c4b3e54ceb0d43688ffc0607a151a55e0
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/click-odoo-contrib/default.nix            | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/click-odoo-contrib/default.nix b/pkgs/development/python-modules/click-odoo-contrib/default.nix
index 06bc06102438..eeae9cb6f47c 100644
--- a/pkgs/development/python-modules/click-odoo-contrib/default.nix
+++ b/pkgs/development/python-modules/click-odoo-contrib/default.nix
@@ -2,11 +2,9 @@
   buildPythonPackage,
   click-odoo,
   fetchPypi,
-  importlib-resources,
   lib,
   manifestoo-core,
   nix-update-script,
-  pythonOlder,
   setuptools-scm,
 }:
 
@@ -26,8 +24,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     click-odoo
     manifestoo-core
-  ]
-  ++ lib.optionals (pythonOlder "3.9") [ importlib-resources ];
+  ];
 
   passthru.updateScript = nix-update-script { };
 
