From: "nanoyaki" <hanakretzer@nanoyaki.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/shoko: fix linkFarm
Date: Sat, 27 Dec 2025 18:11:30 +0000
Message-ID: <474610.patch.ea0af5f16357@nixpkgs.nixlore.dev>
In-Reply-To: <474610@nixpkgs.nixlore.dev>
References: <474610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474610/commits/ea0af5f163572cce921cad8330d3c8f547a2fea9
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/shoko.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/shoko.nix b/nixos/modules/services/misc/shoko.nix
index 9183e14a5919..180341287e3e 100644
--- a/nixos/modules/services/misc/shoko.nix
+++ b/nixos/modules/services/misc/shoko.nix
@@ -67,7 +67,14 @@ in
         ''
         + optionalString (cfg.plugins != [ ]) ''
           rm -rf "$STATE_DIRECTORY/plugins"
-          ln -s '${pkgs.linkFarmFromDrvs cfg.plugins}' "$STATE_DIRECTORY/plugins"
+          ln -s '${
+            pkgs.linkFarm "plugins" (
+              map (pkg: {
+                inherit (pkg) name;
+                path = "${pkg}/lib/${pkg.pname}";
+              }) cfg.plugins
+            )
+          }' "$STATE_DIRECTORY/plugins"
         '';
 
       serviceConfig = {
