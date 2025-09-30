From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/48] lib/types: refactor ints.between
Date: Tue, 30 Sep 2025 17:02:48 +0000
Message-ID: <447536.patch.9d0a0b035e06@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/9d0a0b035e062c196121a0ed54c33e1996c3d554
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 4c8a8867fa7c..c2a045c3d9f2 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -465,11 +465,12 @@ let
           between =
             lowest: highest:
             assert lib.assertMsg (lowest <= highest) "ints.between: lowest must be smaller than highest";
-            addCheck int (x: x >= lowest && x <= highest)
-            // {
-              name = "intBetween";
-              description = "integer between ${betweenDesc lowest highest}";
-            };
+            (addCheck int (x: x >= lowest && x <= highest)).extend (
+              final: prev: {
+                name = "intBetween";
+                description = "integer between ${betweenDesc lowest highest}";
+              }
+            );
           ign =
             lowest: highest: name: docStart:
             between lowest highest
