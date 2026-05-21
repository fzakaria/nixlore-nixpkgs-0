From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] lib.lists.flatten: save function call when recursing
Date: Thu, 21 May 2026 23:31:55 +0000
Message-ID: <522834.patch.0f096eb28727@nixpkgs.nixlore.dev>
In-Reply-To: <522834@nixpkgs.nixlore.dev>
References: <522834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522834/commits/0f096eb287273bb5c943cb40178ce9b6c4bba047
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index 860bf5560797..8766d3f25d21 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -445,7 +445,7 @@ rec {
 
     :::
   */
-  flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
+  flatten = x: if isList x then concatMap flatten x else [ x ];
 
   /**
     Remove elements equal to `e` from a list.  Useful for `buildInputs`.
