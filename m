From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/48] lib/types: refactor string
Date: Tue, 30 Sep 2025 17:02:55 +0000
Message-ID: <447536.patch.02b5b9e1fffb@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/02b5b9e1fffb6704f26a8264e7ef72c3ace2a78e
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 27bf2dbafded..0aafeddfb870 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -657,10 +657,11 @@ let
         lib.warn
           "The type `types.string` is deprecated. See https://github.com/NixOS/nixpkgs/pull/66346 for better alternative types."
           (
-            separatedString ""
-            // {
-              name = "string";
-            }
+            (separatedString "").extend (
+              final: prev: {
+                name = "string";
+              }
+            )
           );
 
       passwdEntry =
