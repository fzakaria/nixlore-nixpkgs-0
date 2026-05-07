From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] lib.options: put case that should never happen second
Date: Thu, 07 May 2026 20:25:33 +0000
Message-ID: <517802.patch.37b097c201ab@nixpkgs.nixlore.dev>
In-Reply-To: <517802@nixpkgs.nixlore.dev>
References: <517802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517802/commits/37b097c201ab0cc1787a7b68c7a36e780512accd
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 71ce469c3c82..3e9b678679a9 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -508,13 +508,13 @@ rec {
   */
   mergeEqualOption =
     loc: defs:
-    if defs == [ ] then
-      abort "This case should never happen."
     # Returns early if we only have one element
     # This also makes it work for functions, because the foldl' below would try
     # to compare the first element with itself, which is false for functions
-    else if length defs == 1 then
+    if length defs == 1 then
       (head defs).value
+    else if defs == [ ] then
+      abort "This case should never happen."
     else
       (foldl' (
         first: def:
