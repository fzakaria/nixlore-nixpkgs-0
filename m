From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] lib.lists.take: rewrite to not call `sublist`
Date: Thu, 21 May 2026 23:31:50 +0000
Message-ID: <522834.patch.097288cc6f01@nixpkgs.nixlore.dev>
In-Reply-To: <522834@nixpkgs.nixlore.dev>
References: <522834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522834/commits/097288cc6f01f55e3bedd7c67fde5f633e21b11a
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index 7fb9d21a1f2e..fc26a68af50b 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -1508,7 +1508,12 @@ rec {
 
     :::
   */
-  take = count: sublist 0 count;
+  take =
+    count: list:
+    let
+      len = length list;
+    in
+    genList (elemAt list) (if count > len then len else count);
 
   /**
     Returns the last (at most) N elements of a list.
