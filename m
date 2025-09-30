From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/48] lib/tests/modules/default-type-merge-both: refactor
Date: Tue, 30 Sep 2025 17:02:38 +0000
Message-ID: <447536.patch.61b8e46aaf0e@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/61b8e46aaf0e83d6816a92b3963e131f4e6266cf
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules/default-type-merge-both.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/tests/modules/default-type-merge-both.nix b/lib/tests/modules/default-type-merge-both.nix
index 0b02b940f8b1..89b08da9c794 100644
--- a/lib/tests/modules/default-type-merge-both.nix
+++ b/lib/tests/modules/default-type-merge-both.nix
@@ -1,12 +1,12 @@
 { lib, options, ... }:
 let
-  foo = lib.mkOptionType {
+  foo = lib.mkOptionType (self: {
     name = "foo";
-    functor = lib.types.defaultFunctor "foo" // {
+    functor = lib.types.defaultFunctor self // {
       wrapped = lib.types.int;
       payload = 10;
     };
-  };
+  });
 in
 {
   imports = [
