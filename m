From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! lib.attrsets.mergeAttrsList: simplify
Date: Mon, 13 Jul 2026 02:40:07 +0000
Message-ID: <541292.patch.415584ec2716@nixpkgs.nixlore.dev>
In-Reply-To: <541292@nixpkgs.nixlore.dev>
References: <541292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541292/commits/415584ec2716ba23699a93acc627b84f02a27cf8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index ddcd0b5b796e..cd7adb692a75 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1608,8 +1608,7 @@ rec {
 
     :::
   */
-  # Since earlier elements take precedence in `listToAttrs`, we need to reverse first.
-  mergeAttrsList = list: listToAttrs (reverseList (concatMap attrsToList list));
+  mergeAttrsList = zipAttrsWith (_: values: elemAt values (length values - 1));
 
   /**
     Update `lhs` so that `rhs` wins for any given attribute path that occurs in both.
