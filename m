From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trivial-builders/linkFarm: use listToAttrs instead of folding
Date: Tue, 04 Aug 2026 18:29:33 +0000
Message-ID: <549243.patch.b199eb3681be@nixpkgs.nixlore.dev>
In-Reply-To: <549243@nixpkgs.nixlore.dev>
References: <549243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549243/commits/b199eb3681be5d413a6f9bbb1adefe8e2d63f141
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 792806ddda9b..b33f75e34676 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -637,9 +637,17 @@ rec {
       entries' =
         if (lib.isAttrs entries) then
           entries
-        # We do this foldl to have last-wins semantics in case of repeated entries
         else if (lib.isList entries) then
-          foldl' (a: b: a // { "${b.name}" = b.path; }) { } entries
+          # listToAttrs takes the first attribute with a given name, so we
+          # reverse the list to get last-wins semantics in case of repeated entries
+          lib.listToAttrs (
+            lib.reverseList (
+              map (entry: {
+                inherit (entry) name;
+                value = entry.path;
+              }) entries
+            )
+          )
         else
           throw "linkFarm entries must be either attrs or a list!";
 
