From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.systems: foldl -> foldl'
Date: Sat, 16 May 2026 03:53:40 +0000
Message-ID: <520712.patch.5a4597cc83f9@nixpkgs.nixlore.dev>
In-Reply-To: <520712@nixpkgs.nixlore.dev>
References: <520712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520712/commits/5a4597cc83f933e478749e9c424e41751cfa36e5
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index f2be7c2c5094..4c05525c9b36 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -3,7 +3,7 @@
 let
   inherit (lib)
     any
-    foldl
+    foldl'
     hasInfix
     isAttrs
     isList
@@ -692,7 +692,7 @@ let
       };
     in
     assert final.useAndroidPrebuilt -> final.isAndroid;
-    assert foldl (pass: { assertion, message }: if assertion final then pass else throw message) true (
+    assert foldl' (pass: { assertion, message }: if assertion final then pass else throw message) true (
       final.parsed.abi.assertions or [ ]
     );
     final;
