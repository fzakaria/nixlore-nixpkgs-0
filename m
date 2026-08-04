From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lib.types.attrs: special-case singleton
Date: Tue, 04 Aug 2026 18:58:18 +0000
Message-ID: <549252.patch.79a0a2dea56a@nixpkgs.nixlore.dev>
In-Reply-To: <549252@nixpkgs.nixlore.dev>
References: <549252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549252/commits/79a0a2dea56ae73190948da9359c786681af0018
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index e3c88ef84404..ed206aa27f95 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -597,7 +597,9 @@ rec {
     name = "attrs";
     description = "attribute set";
     check = isAttrs;
-    merge = loc: foldl' (res: def: res // def.value) { };
+    merge =
+      loc: defs:
+      if length defs == 1 then (head defs).value else foldl' (res: def: res // def.value) { } defs;
     emptyValue = {
       value = { };
     };
