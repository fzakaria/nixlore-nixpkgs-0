From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] lib/modules/mergeModules: avoid mapping over empty list
Date: Thu, 05 Nov 2026 08:14:03 +0000
Message-ID: <583510.patch.196f45d2664e@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/196f45d2664ec7c45df4eacaf1d810156770b855
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 653a63ab095e..1b44928f10f6 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -984,14 +984,17 @@ let
           concatLists (
             mapAttrsToList (
               name: defs:
-              map (
-                def:
-                def
-                // {
-                  # Set this so we know when the definition first left unmatched territory
-                  prefix = [ name ] ++ (def.prefix or [ ]);
-                }
-              ) defs
+              if defs == [ ] then
+                defs
+              else
+                map (
+                  def:
+                  def
+                  // {
+                    # Set this so we know when the definition first left unmatched territory
+                    prefix = [ name ] ++ (def.prefix or [ ]);
+                  }
+                ) defs
             ) unmatchedDefnsByName
           );
     };
