From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] lib.lists.takeEnd: rewrite to not call `sublist`
Date: Thu, 21 May 2026 23:31:52 +0000
Message-ID: <522834.patch.bb3308e01eb5@nixpkgs.nixlore.dev>
In-Reply-To: <522834@nixpkgs.nixlore.dev>
References: <522834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522834/commits/bb3308e01eb581dac83f0370c4a0e5ab564799e2
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index f48cf19ea3f2..0892406f6815 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -1547,7 +1547,13 @@ rec {
 
     :::
   */
-  takeEnd = n: xs: drop (max 0 (length xs - n)) xs;
+  takeEnd =
+    count: list:
+    let
+      len = length list;
+      start = if count > len then 0 else len - count;
+    in
+    genList (i: elemAt list (start + i)) (if start > len then 0 else len - start);
 
   /**
     Remove the first (at most) N elements of a list.
