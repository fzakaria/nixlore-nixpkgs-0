From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/48] lib/types: refactor passwdEntry
Date: Tue, 30 Sep 2025 17:02:56 +0000
Message-ID: <447536.patch.304408d4fd36@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/304408d4fd36955c63fa2ff8b8339cb95bb2b79c
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 0aafeddfb870..a402cdd343d5 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -666,14 +666,16 @@ let
 
       passwdEntry =
         entryType:
-        addCheck entryType (str: !(hasInfix ":" str || hasInfix "\n" str))
-        // {
-          name = "passwdEntry ${entryType.name}";
-          description = "${
-            optionDescriptionPhrase (class: class == "noun") entryType
-          }, not containing newlines or colons";
-          descriptionClass = "nonRestrictiveClause";
-        };
+        (addCheck entryType (str: !(hasInfix ":" str || hasInfix "\n" str))).extend (
+          final: prev: {
+            name = "passwdEntry ${entryType.name}";
+            description = "${
+              optionDescriptionPhrase (class: class == "noun") entryType
+            }, not containing newlines or colons";
+            descriptionClass = "nonRestrictiveClause";
+            __constructor__ = passwdEntry;
+          }
+        );
 
       attrs = mkOptionType {
         name = "attrs";
