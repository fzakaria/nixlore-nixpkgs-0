From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/attrsets: use builtins.filterAttrs when available
Date: Wed, 11 Mar 2026 19:14:26 +0000
Message-ID: <498999.patch.3cd8e6b4e58a@nixpkgs.nixlore.dev>
In-Reply-To: <498999@nixpkgs.nixlore.dev>
References: <498999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498999/commits/3cd8e6b4e58a4d4f5de66473552eabce63fede2a
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Determinate Nix provides `builtins.filterAttrs` as a native builtin.
Use it when available with a fallback to the existing implementation,
following the same pattern as `builtins.groupBy`, `builtins.zipAttrsWith`,
and other optional builtins.
---
 lib/attrsets.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 932b66b9cfb6..fccea98d6f4d 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -659,7 +659,9 @@ rec {
 
     :::
   */
-  filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
+  filterAttrs =
+    builtins.filterAttrs
+      or (pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set)));
 
   /**
     Filter an attribute set recursively by removing all attributes for
