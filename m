From: "Shravan Mandava" <shravan@mandava8.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cgit: update settings w/ served paths when virtual-root is set
Date: Tue, 03 Nov 2026 22:20:46 +0000
Message-ID: <582851.patch.1944853bcac0@nixpkgs.nixlore.dev>
In-Reply-To: <582851@nixpkgs.nixlore.dev>
References: <582851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582851/commits/1944853bcac00807a7a27bc6f86454e148d749ec
X-GitHub-Login: AverageComet250
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cgit.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
index af5c28d3872c..0149ebac8416 100644
--- a/nixos/modules/services/networking/cgit.nix
+++ b/nixos/modules/services/networking/cgit.nix
@@ -92,7 +92,16 @@ let
       # global settings
       ${lib.concatStringsSep "\n" (
         lib.flatten (
-          lib.mapAttrsToList cgitrcEntry ({ virtual-root = cfg.nginx.location; } // cfg.settings)
+          lib.mapAttrsToList cgitrcEntry (
+            {
+              virtual-root = cfg.nginx.location;
+              css = "${stripLocation cfg}/cgit.css";
+              js = "${stripLocation cfg}/cgit.js";
+              logo = "${stripLocation cfg}/cgit.png";
+              favicon = "${stripLocation cfg}/favicon.ico";
+            }
+            // cfg.settings
+          )
         )
       )}
       ${lib.optionalString (cfg.scanPath != null) (cgitrcLine "scan-path" cfg.scanPath)}
