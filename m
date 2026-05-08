From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] lib.modules: beta reduce mergeOptionDecls for free
Date: Fri, 08 May 2026 01:08:22 +0000
Message-ID: <517881.patch.be514e8dad27@nixpkgs.nixlore.dev>
In-Reply-To: <517881@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881/commits/be514e8dad27a137ea0c2ce47e9b48c8d11cacc7
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index cf44e3c66854..00d7605e9d9d 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1038,7 +1038,7 @@ let
     : 2\. Function argument
   */
   mergeOptionDecls =
-    loc: opts:
+    loc:
     foldl'
       (
         res: opt:
@@ -1103,8 +1103,7 @@ let
         declarations = [ ];
         declarationPositions = [ ];
         options = [ ];
-      }
-      opts;
+      };
 
   /**
     Merge all the definitions of an option to produce the final
