From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lib.cli.toGNUCommandLine: move variable definition to higher scope
Date: Sun, 21 Jun 2026 20:23:20 +0000
Message-ID: <534026.patch.1ffe9499a21e@nixpkgs.nixlore.dev>
In-Reply-To: <534026@nixpkgs.nixlore.dev>
References: <534026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534026/commits/1ffe9499a21e711952fca064b9158e8e45bc2160
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/cli.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/lib/cli.nix b/lib/cli.nix
index 26c2b545ae72..9995a062fad9 100644
--- a/lib/cli.nix
+++ b/lib/cli.nix
@@ -155,7 +155,6 @@ rec {
 
           optionValueSeparator ? null,
         }:
-        options:
         let
           render =
             k: v:
@@ -165,9 +164,8 @@ rec {
               mkList k v
             else
               mkOption k v;
-
         in
-        concatLists (mapAttrsToList render options)
+        options: concatLists (mapAttrsToList render options)
       );
 
   /**
