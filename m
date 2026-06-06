From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.attrsets.mergeAttrsList: check equality instead of comparing
Date: Sat, 06 Jun 2026 06:57:44 +0000
Message-ID: <528677.patch.2d99119aa0e6@nixpkgs.nixlore.dev>
In-Reply-To: <528677@nixpkgs.nixlore.dev>
References: <528677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528677/commits/2d99119aa0e670d6950379c9645788f29f64a942
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 059efe2a372a..7dae595c9e39 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1612,13 +1612,15 @@ rec {
       binaryMerge =
         start: end:
         # assert start < end; # Invariant
-        if end - start >= 2 then
+        if end - start == 1 then
+          # Base case - there will be exactly 1 element due to the invariant, in
+          # which case we just return it directly
+          elemAt list start
+        else
           # If there's at least 2 elements, split the range in two, recurse on each part and merge the result
+          # Relies on floor for odd results
           # The invariant is satisfied because each half will have at least 1 element
-          binaryMerge start ((start + end) / 2) // binaryMerge ((start + end) / 2) end
-        else
-          # Otherwise there will be exactly 1 element due to the invariant, in which case we just return it directly
-          elemAt list start;
+          binaryMerge start ((start + end) / 2) // binaryMerge ((start + end) / 2) end;
     in
     if list == [ ] then
       # Calling binaryMerge as below would not satisfy its invariant
