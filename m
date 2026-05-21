From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] lib.lists.toposort: avoid reversing element causing a cycle
Date: Thu, 21 May 2026 23:31:58 +0000
Message-ID: <522834.patch.4e2f331f872b@nixpkgs.nixlore.dev>
In-Reply-To: <522834@nixpkgs.nixlore.dev>
References: <522834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522834/commits/4e2f331f872ba43e43fc62792ce4c96827fd4c7a
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index 75cdf3cbf499..9863c064426d 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -1262,7 +1262,7 @@ rec {
         else if dfsthis ? cycle then
           # there's a cycle, starting from the current vertex, return it
           {
-            cycle = reverseList ([ dfsthis.cycle ] ++ dfsthis.visited);
+            cycle = reverseList dfsthis.visited ++ [ dfsthis.cycle ];
             inherit (dfsthis) loops;
           }
         else if toporest ? cycle then
