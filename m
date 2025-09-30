From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/48] lib/types: refactor nonEmptyListOf
Date: Tue, 30 Sep 2025 17:02:40 +0000
Message-ID: <447536.patch.69304ad554fd@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/69304ad554fd58a309e9cc145e4b9d67e01fc235
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 149f8d5fa021..034f9759f6d6 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -819,12 +819,12 @@ let
         let
           list = addCheck (types.listOf elemType) (l: l != [ ]);
         in
-        list
-        // {
-          description = "non-empty ${optionDescriptionPhrase (class: class == "noun") list}";
-          emptyValue = { }; # no .value attr, meaning unset
-          substSubModules = m: nonEmptyListOf (elemType.substSubModules m);
-        };
+        list.extend (
+          final: prev: {
+            description = "non-empty ${optionDescriptionPhrase (class: class == "noun") list}";
+            emptyValue = { }; # no .value attr, meaning unset
+          }
+        );
 
       attrsOf = elemType: attrsWith { inherit elemType; };
 
