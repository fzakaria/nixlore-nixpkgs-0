From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/48] lib/tests/modules/declare-lazyAttrsOf: refactor value type
Date: Tue, 30 Sep 2025 17:03:01 +0000
Message-ID: <447536.patch.da95b0ff0ec1@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/da95b0ff0ec18f32edc738834bd70f299e23c7fb
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules/declare-lazyAttrsOf.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/tests/modules/declare-lazyAttrsOf.nix b/lib/tests/modules/declare-lazyAttrsOf.nix
index f98b705760f7..a29f73c232b0 100644
--- a/lib/tests/modules/declare-lazyAttrsOf.nix
+++ b/lib/tests/modules/declare-lazyAttrsOf.nix
@@ -1,7 +1,7 @@
 { lib, ... }:
 {
   options.value = lib.mkOption {
-    type = lib.types.lazyAttrsOf (lib.types.str // { emptyValue.value = "empty"; });
+    type = lib.types.lazyAttrsOf (lib.types.str.extend (final: prev: { emptyValue.value = "empty"; }));
     default = { };
   };
 }
