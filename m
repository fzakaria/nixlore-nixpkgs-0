From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/43] python3Packages.pluthon: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:28:10 +0000
Message-ID: <481332.patch.4590fce06dc7@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/4590fce06dc7dd136ca8efcc8921b327df3b6a03
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pluthon/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pluthon/default.nix b/pkgs/development/python-modules/pluthon/default.nix
index aae077325b35..328d6272f3ad 100644
--- a/pkgs/development/python-modules/pluthon/default.nix
+++ b/pkgs/development/python-modules/pluthon/default.nix
@@ -3,10 +3,8 @@
   fetchFromGitHub,
   buildPythonPackage,
   setuptools,
-  pythonOlder,
   # Python deps
   uplc,
-  graphlib-backport,
   ordered-set,
 }:
 
@@ -27,8 +25,7 @@ buildPythonPackage rec {
     setuptools
     uplc
     ordered-set
-  ]
-  ++ lib.optional (pythonOlder "3.9") graphlib-backport;
+  ];
 
   pythonImportsCheck = [ "pluthon" ];
 
