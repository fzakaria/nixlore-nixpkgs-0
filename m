From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/65] dt-schema: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:05 +0000
Message-ID: <481065.patch.46b83ef089a4@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/46b83ef089a44935bcdf806a81abb72ad54f610b
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dt-schema/package.nix | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/dt/dt-schema/package.nix b/pkgs/by-name/dt/dt-schema/package.nix
index 446e47f7b9ef..6aacd1306435 100644
--- a/pkgs/by-name/dt/dt-schema/package.nix
+++ b/pkgs/by-name/dt/dt-schema/package.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   python3,
 }:
 
@@ -16,22 +15,10 @@ let
           hash = "sha256-D4ZEN6uLYHa6ZwdFPvj5imoNUSqA6T+KvbZ29zfstg0=";
         };
 
-        propagatedBuildInputs =
-          with self;
-          (
-            [
-              attrs
-              pyrsistent
-            ]
-            ++ lib.optionals (pythonOlder "3.8") [
-              importlib-metadata
-              typing-extensions
-            ]
-            ++ lib.optionals (pythonOlder "3.9") [
-              importlib-resources
-              pkgutil-resolve-name
-            ]
-          );
+        propagatedBuildInputs = with self; [
+          attrs
+          pyrsistent
+        ];
       });
     };
   };
