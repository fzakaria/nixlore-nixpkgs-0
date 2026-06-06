From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.attrsets.mergeAttrsList: use simpler midpoint function
Date: Sat, 06 Jun 2026 06:57:43 +0000
Message-ID: <528677.patch.dd16d43a35d1@nixpkgs.nixlore.dev>
In-Reply-To: <528677@nixpkgs.nixlore.dev>
References: <528677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528677/commits/dd16d43a35d19360351c4228ce71146650e27f08
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 932b66b9cfb6..059efe2a372a 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1615,7 +1615,7 @@ rec {
         if end - start >= 2 then
           # If there's at least 2 elements, split the range in two, recurse on each part and merge the result
           # The invariant is satisfied because each half will have at least 1 element
-          binaryMerge start (start + (end - start) / 2) // binaryMerge (start + (end - start) / 2) end
+          binaryMerge start ((start + end) / 2) // binaryMerge ((start + end) / 2) end
         else
           # Otherwise there will be exactly 1 element due to the invariant, in which case we just return it directly
           elemAt list start;
