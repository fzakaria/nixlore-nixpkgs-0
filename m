From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/65] python3Packages.quandl: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:56:03 +0000
Message-ID: <481065.patch.907a9df6d7b6@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/907a9df6d7b674ae74ca1b17ec71000288fe05bc
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/quandl/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/quandl/default.nix b/pkgs/development/python-modules/quandl/default.nix
index d07931c724b0..5a6cef69983b 100644
--- a/pkgs/development/python-modules/quandl/default.nix
+++ b/pkgs/development/python-modules/quandl/default.nix
@@ -5,7 +5,6 @@
   faker,
   fetchPypi,
   httpretty,
-  importlib-metadata,
   inflection,
   jsondate,
   mock,
@@ -15,7 +14,6 @@
   parameterized,
   pytestCheckHook,
   python-dateutil,
-  pythonOlder,
   requests,
   six,
 }:
@@ -41,8 +39,7 @@ buildPythonPackage rec {
     python-dateutil
     six
     more-itertools
-  ]
-  ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
+  ];
 
   nativeCheckInputs = [
     factory-boy
