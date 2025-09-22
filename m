From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/75] lib/strings-with-deps: lib.listToAttrs -> { }
Date: Mon, 22 Sep 2025 23:31:50 +0000
Message-ID: <445357.patch.7b28ac18911e@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/7b28ac18911e17c4e64231506a03cae6a4f2e14d
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings-with-deps.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/lib/strings-with-deps.nix b/lib/strings-with-deps.nix
index 6322cad11995..883f4c8e4dab 100644
--- a/lib/strings-with-deps.nix
+++ b/lib/strings-with-deps.nix
@@ -46,7 +46,6 @@ let
     concatStringsSep
     head
     isAttrs
-    listToAttrs
     tail
     ;
 in
@@ -152,15 +151,7 @@ rec {
           else if done ? ${entry} then
             f done (tail todo)
           else
-            f (
-              done
-              // listToAttrs [
-                {
-                  name = entry;
-                  value = 1;
-                }
-              ]
-            ) ([ predefined.${entry} ] ++ tail todo);
+            f (done // { ${entry} = 1; }) ([ predefined.${entry} ] ++ tail todo);
     in
     (f { } arg).result;
 
