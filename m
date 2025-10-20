From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] harlequin: 2.1.2 -> 2.2.1
Date: Mon, 20 Oct 2025 21:27:22 +0000
Message-ID: <454002.patch.4a175a6233d0@nixpkgs.nixlore.dev>
In-Reply-To: <454002@nixpkgs.nixlore.dev>
References: <454002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454002/commits/4a175a6233d08e8a5717ad275dce237ac4ec13f6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tconbeer/harlequin/compare/v2.1.2...v2.2.1

Changelog: https://github.com/tconbeer/harlequin/releases/tag/v2.2.1
---
 pkgs/by-name/ha/harlequin/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index e763306485a0..6a06668e656c 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -26,32 +26,37 @@ let
           hash = "sha256-J7Sb4nv9wOl1JnR6Ky4XS9HZHABKtNKPB3uYfC/UGO4=";
         };
       });
+
+      textual-textarea = super.textual-textarea.overridePythonAttrs (old: {
+        pythonRelaxDeps = old.pythonRelaxDeps ++ [ "textual" ];
+      });
     };
   };
   pythonPackages = python.pkgs;
 in
 pythonPackages.buildPythonApplication rec {
   pname = "harlequin";
-  version = "2.1.2";
+  version = "2.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tconbeer";
     repo = "harlequin";
     tag = "v${version}";
-    hash = "sha256-uHzhAI8ppp6aoveMPcLCQX2slhbor5Qy+IoTui+RP7M=";
+    hash = "sha256-uBHzoawvhEeRjcvm+R3nft37cEv+1sqx9crYUbC7pRo=";
   };
 
   pythonRelaxDeps = [
     "numpy"
     "pyarrow"
+    "questionary"
+    "rich-click"
     "textual"
     "tree-sitter"
     "tree-sitter-sql"
-    "rich-click"
   ];
 
-  build-system = with pythonPackages; [ poetry-core ];
+  build-system = with pythonPackages; [ hatchling ];
 
   nativeBuildInputs = [ glibcLocales ];
 
