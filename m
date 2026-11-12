From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/akkoma: do not suggest the use of passAsFile
Date: Thu, 12 Nov 2026 14:37:55 +0000
Message-ID: <587220.patch.9734178a3679@nixpkgs.nixlore.dev>
In-Reply-To: <587220@nixpkgs.nixlore.dev>
References: <587220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587220/commits/9734178a367979f60c25a7abe694f7d93b1a528b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

passAsFile does not work when structuredAttrs are enabled.
---
 nixos/modules/services/web-apps/akkoma.md | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/akkoma.md b/nixos/modules/services/web-apps/akkoma.md
index 1b4cb141a147..32eb23f04e37 100644
--- a/nixos/modules/services/web-apps/akkoma.md
+++ b/nixos/modules/services/web-apps/akkoma.md
@@ -170,7 +170,7 @@ derivation.
   services.akkoma.frontends.primary.package =
     pkgs.runCommand "akkoma-fe"
       {
-        config = builtins.toJSON {
+        configPath = (pkgs.formats.json { }).generate "config.json" {
           expertLevel = 1;
           collapseMessageWithSubject = false;
           stopGifs = false;
@@ -186,14 +186,13 @@ derivation.
           jq
           lndir
         ];
-        passAsFile = [ "config" ];
       }
       ''
         mkdir $out
         lndir ${pkgs.akkoma-frontends.akkoma-fe} $out
 
         rm $out/static/config.json
-        jq -s add ${pkgs.akkoma-frontends.akkoma-fe}/static/config.json ${config} \
+        jq -s add ${pkgs.akkoma-frontends.akkoma-fe}/static/config.json $configPath \
           >$out/static/config.json
       '';
 }
