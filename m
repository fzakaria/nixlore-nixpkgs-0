From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/75] nixos/users-groups: lib.listToAttrs -> { }
Date: Mon, 22 Sep 2025 23:31:51 +0000
Message-ID: <445357.patch.405757904878@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/405757904878adc59c47b3e632307563702bb0fc
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 59f1b44483df..b70dd8ebd9ed 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -25,7 +25,6 @@ let
     hasAttr
     id
     length
-    listToAttrs
     literalExpression
     mapAttrs'
     mapAttrsToList
@@ -584,14 +583,9 @@ let
         let
           id = toString (getAttr idAttr (getAttr name set));
           exists = hasAttr id acc;
-          newAcc =
-            acc
-            // (listToAttrs [
-              {
-                name = id;
-                value = true;
-              }
-            ]);
+          newAcc = acc // {
+            ${id} = true;
+          };
         in
         if dup then
           args
