From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] lib.lists.drop: rewrite to not call `sublist`
Date: Thu, 21 May 2026 23:31:51 +0000
Message-ID: <522834.patch.3621649b1911@nixpkgs.nixlore.dev>
In-Reply-To: <522834@nixpkgs.nixlore.dev>
References: <522834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522834/commits/3621649b191156d757a3a0ec858248dfe926e7cb
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index fc26a68af50b..f48cf19ea3f2 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -1581,7 +1581,12 @@ rec {
 
     :::
   */
-  drop = count: list: sublist count (length list) list;
+  drop =
+    count: list:
+    let
+      len = length list;
+    in
+    genList (n: elemAt list (n + count)) (if count > len then 0 else len - count);
 
   /**
     Remove the last (at most) N elements of a list.
