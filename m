From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] nixos/users-groups: lib.listToAttrs -> { }
Date: Sun, 26 Oct 2025 11:13:19 +0000
Message-ID: <455794.patch.106253327615@nixpkgs.nixlore.dev>
In-Reply-To: <455794@nixpkgs.nixlore.dev>
References: <455794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455794/commits/1062533276153df73a45b73ba727052f50b1d3a6
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 0399962418ad..40a2186ef672 100644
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
