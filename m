From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] lib.options: use `any` instead of `foldl'` for bools
Date: Thu, 07 May 2026 20:25:31 +0000
Message-ID: <517802.patch.2847f632de2e@nixpkgs.nixlore.dev>
In-Reply-To: <517802@nixpkgs.nixlore.dev>
References: <517802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517802/commits/2847f632de2eae53cc44db04ea011ed66e9dcbf0
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/options.nix b/lib/options.nix
index be3ab69a72ad..59198894d2df 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -6,6 +6,7 @@
 let
   inherit (lib)
     all
+    any
     collect
     concatLists
     concatMap
@@ -441,7 +442,7 @@ rec {
     else if all isAttrs list then
       foldl' lib.mergeAttrs { } list
     else if all isBool list then
-      foldl' lib."or" false list
+      any (x: x) list
     else if all isString list then
       lib.concatStrings list
     else if all isInt list && all (x: x == head list) list then
