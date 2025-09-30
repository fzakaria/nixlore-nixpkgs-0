From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/48] lib/types: refactor pkgs
Date: Tue, 30 Sep 2025 17:02:58 +0000
Message-ID: <447536.patch.c570195fe28a@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/c570195fe28ab31669234176fd93698cbb30ba1f
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index cb9e0b943fc0..777ba457c2ec 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -717,12 +717,14 @@ let
       );
 
       pkgs = addCheck (
-        unique { message = "A Nixpkgs pkgs set can not be merged with another pkgs set."; } attrs
-        // {
-          name = "pkgs";
-          descriptionClass = "noun";
-          description = "Nixpkgs package set";
-        }
+        (unique { message = "A Nixpkgs pkgs set can not be merged with another pkgs set."; } attrs).extend
+        (
+          final: prev: {
+            name = "pkgs";
+            descriptionClass = "noun";
+            description = "Nixpkgs package set";
+          }
+        )
       ) (x: (x._type or null) == "pkgs");
 
       path = pathWith {
