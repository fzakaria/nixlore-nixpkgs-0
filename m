From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/65] python3Packages.evaluate: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:35 +0000
Message-ID: <481065.patch.893e3cfa45f0@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/893e3cfa45f0654dc881d9f25b7b7352390870d5
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/evaluate/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/evaluate/default.nix b/pkgs/development/python-modules/evaluate/default.nix
index 30ca31579b9f..a5892b4359ca 100644
--- a/pkgs/development/python-modules/evaluate/default.nix
+++ b/pkgs/development/python-modules/evaluate/default.nix
@@ -2,12 +2,10 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   datasets,
   dill,
   fsspec,
   huggingface-hub,
-  importlib-metadata,
   multiprocess,
   numpy,
   packaging,
@@ -44,8 +42,7 @@ buildPythonPackage rec {
     fsspec
     huggingface-hub
     packaging
-  ]
-  ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
+  ];
 
   # most tests require internet access.
   doCheck = false;
