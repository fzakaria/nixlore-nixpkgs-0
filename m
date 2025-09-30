From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/48] lib/types: refactor ints.ign
Date: Tue, 30 Sep 2025 17:02:49 +0000
Message-ID: <447536.patch.d3e8e8d8b9a8@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/d3e8e8d8b9a812aa68705226e7f08eba94f83584
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index c2a045c3d9f2..b217dc303db4 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -473,11 +473,12 @@ let
             );
           ign =
             lowest: highest: name: docStart:
-            between lowest highest
-            // {
-              inherit name;
-              description = docStart + "; between ${betweenDesc lowest highest}";
-            };
+            (between lowest highest).extend (
+              final: prev: {
+                inherit name;
+                description = docStart + "; between ${betweenDesc lowest highest}";
+              }
+            );
           unsign =
             bit: range: ign 0 (range - 1) "unsignedInt${toString bit}" "${toString bit} bit unsigned integer";
           sign =
