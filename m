From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gym: remove superfluous pythonOlder
Date: Tue, 13 Jan 2026 13:27:39 +0000
Message-ID: <479683.patch.01d55cbdcdfa@nixpkgs.nixlore.dev>
In-Reply-To: <479683@nixpkgs.nixlore.dev>
References: <479683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479683/commits/01d55cbdcdfa102cbabad131c866141a425d11fb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gym/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/gym/default.nix b/pkgs/development/python-modules/gym/default.nix
index 28c3e53d8128..def9216faed5 100644
--- a/pkgs/development/python-modules/gym/default.nix
+++ b/pkgs/development/python-modules/gym/default.nix
@@ -11,8 +11,6 @@
   cloudpickle,
   numpy,
   gym-notices,
-  importlib-metadata,
-  pythonOlder,
 
   # tests
   moviepy,
@@ -62,8 +60,7 @@ buildPythonPackage rec {
     cloudpickle
     numpy
     gym-notices
-  ]
-  ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
+  ];
 
   pythonImportsCheck = [ "gym" ];
 
