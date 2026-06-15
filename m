From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.lists: remove fold
Date: Mon, 15 Jun 2026 02:32:39 +0000
Message-ID: <531845.patch.ac96b0d751c0@nixpkgs.nixlore.dev>
In-Reply-To: <531845@nixpkgs.nixlore.dev>
References: <531845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531845/commits/ac96b0d751c04545865c64295899b626668e3faa
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index 9932d410bd98..8d9ec38b9a28 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -143,13 +143,9 @@ rec {
     fold' 0;
 
   /**
-    `fold` is an alias of `foldr` for historic reasons.
-
-    ::: {.warning}
-    This function will be removed in 26.05.
-    :::
+    `fold` was an alias of `foldr` for historic reasons.
   */
-  fold = warn "fold has been deprecated, use foldr instead" foldr;
+  fold = throw "fold is a removed alias of foldr, use it instead"; # TODO: Remove in 26.11
 
   /**
     “left fold”, like `foldr`, but from the left:
