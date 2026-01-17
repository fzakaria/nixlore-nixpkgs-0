From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/65] python3Packages.importlib-metadata: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:45 +0000
Message-ID: <481065.patch.9882071ebe5f@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/9882071ebe5f5312a40499195edfcfb9dc8eb058
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/importlib-metadata/default.nix            | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/importlib-metadata/default.nix b/pkgs/development/python-modules/importlib-metadata/default.nix
index 31c4f183d4fe..9a311c66a90c 100644
--- a/pkgs/development/python-modules/importlib-metadata/default.nix
+++ b/pkgs/development/python-modules/importlib-metadata/default.nix
@@ -2,10 +2,8 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
   setuptools,
   setuptools-scm,
-  typing-extensions,
   toml,
   zipp,
 
@@ -32,8 +30,7 @@ buildPythonPackage rec {
   dependencies = [
     toml
     zipp
-  ]
-  ++ lib.optionals (pythonOlder "3.8") [ typing-extensions ];
+  ];
 
   # Cyclic dependencies due to pyflakefs
   doCheck = false;
