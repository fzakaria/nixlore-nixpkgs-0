From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: improve implementation of `overrideExisting`
Date: Thu, 06 Aug 2026 11:16:06 +0000
Message-ID: <549843.patch.e74c1dad9dee@nixpkgs.nixlore.dev>
In-Reply-To: <549843@nixpkgs.nixlore.dev>
References: <549843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549843/commits/e74c1dad9dee26a72feb1f693c296df94194f25d
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index d006ed79a2ae..c9a32bb58fe1 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1863,7 +1863,7 @@ rec {
 
     :::
   */
-  overrideExisting = old: new: mapAttrs (name: value: new.${name} or value) old;
+  overrideExisting = old: new: old // intersectAttrs old new;
 
   /**
     Turns a list of strings into a human-readable description of those
