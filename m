From: "cyclopentane" <cyclopentane@aidoskyneen.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/akkoma: change type of extraStatic sources to types.pathInStore
Date: Sun, 14 Dec 2025 13:48:02 +0000
Message-ID: <470736.patch.8a6fb2722f77@nixpkgs.nixlore.dev>
In-Reply-To: <470736@nixpkgs.nixlore.dev>
References: <470736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470736/commits/8a6fb2722f77c94fb51f536b06b68eb3c739fb90
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change makes it possible to define `extraStatic` entries directly
from files in the Nix source tree by setting e.g.
`extraStatic."static/terms-of-service.html" = ./tos.html`. Previously,
is was necessary to use hacks like `pkgs.writeText "tos.html"
(builtins.readFile ./tos.html)` to do that.
---
 nixos/modules/services/web-apps/akkoma.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index f88e8db6fa5b..250f799718ab 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -675,9 +675,9 @@ in
       };
 
       extraStatic = mkOption {
-        type = with types; nullOr (attrsOf package);
+        type = with types; nullOr (attrsOf pathInStore);
         description = ''
-          Attribute set of extra packages to add to the static files directory.
+          Attribute set of extra paths to add to the static files directory.
 
           Do not add frontends here. These should be configured through
           [{option}`services.akkoma.frontends`](#opt-services.akkoma.frontends).
