From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] lib.fileset: inline let variable only used once
Date: Thu, 06 Aug 2026 13:53:11 +0000
Message-ID: <549885.patch.9213fcbd180c@nixpkgs.nixlore.dev>
In-Reply-To: <549885@nixpkgs.nixlore.dev>
References: <549885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549885/commits/9213fcbd180c534a47bb0506285f9ca96a281837
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset/internal.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
index 931d9e9a35c6..ff073904a87b 100644
--- a/lib/fileset/internal.nix
+++ b/lib/fileset/internal.nix
@@ -359,11 +359,10 @@ rec {
       recurse =
         path: tree:
         let
-          entries = _directoryEntries path tree;
           normalisedSubtrees = mapAttrs (
             name: subtree:
             if subtree == "directory" || isAttrs subtree then recurse (path + "/${name}") subtree else subtree
-          ) entries;
+          ) (_directoryEntries path tree);
           subtreeValues = attrValues normalisedSubtrees;
         in
         # This triggers either when all files in a directory are filtered out
