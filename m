From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] lib.attrsets.matchAttrs: check attrset equality before recursing
Date: Thu, 14 May 2026 19:12:22 +0000
Message-ID: <520174.patch.e7a80a051039@nixpkgs.nixlore.dev>
In-Reply-To: <520174@nixpkgs.nixlore.dev>
References: <520174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520174/commits/e7a80a05103903386f33f72a0b527b4c1e38d114
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 96af967c53f8..811225c542f1 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1813,8 +1813,9 @@ rec {
               lhs = pattern.${attr};
               rhs = attrs.${attr};
             in
-            # If attrset check recursively
-            if isAttrs lhs then isAttrs rhs && recurse lhs rhs else lhs == rhs
+            # Simple equality check is primarily for non-attrsets, but we run it
+            # on attrsets too, since it may let us avoid recursing
+            lhs == rhs || isAttrs lhs && isAttrs rhs && recurse lhs rhs
           )
         ) (attrNames pattern);
     in
