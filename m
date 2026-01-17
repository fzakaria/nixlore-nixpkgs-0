From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/65] python3Packages.statmake: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:56:06 +0000
Message-ID: <481065.patch.975f0877f50f@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/975f0877f50fc6ed1b5aec222fb13dde1b44244c
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/statmake/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/statmake/default.nix b/pkgs/development/python-modules/statmake/default.nix
index ba9179ab18d3..8518632fcae6 100644
--- a/pkgs/development/python-modules/statmake/default.nix
+++ b/pkgs/development/python-modules/statmake/default.nix
@@ -7,7 +7,6 @@
   fetchFromGitHub,
   fonttools,
   fs,
-  importlib-metadata,
   poetry-core,
   pytestCheckHook,
   pythonOlder,
@@ -43,8 +42,7 @@ buildPythonPackage rec {
     # required by fonttools[ufo]
     fs
   ]
-  ++ lib.optionals (pythonOlder "3.11") [ exceptiongroup ]
-  ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
+  ++ lib.optionals (pythonOlder "3.11") [ exceptiongroup ];
 
   nativeCheckInputs = [
     pytestCheckHook
