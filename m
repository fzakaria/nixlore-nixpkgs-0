From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/40] xfce: add missing throw
Date: Sat, 27 Dec 2025 02:31:50 +0000
Message-ID: <474484.patch.2e00ca2e1d35@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/2e00ca2e1d357915a187e9681e2087635f1fa93b
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgotten in 45d79792a2bd9d21c1f2e9a1606483a8354128a2.
---
 pkgs/desktops/xfce/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 6ad3dc286e91..10bc0f4f742a 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -7,6 +7,8 @@
   makeScopeWithSplicing',
 }:
 
+# New packages should go to top-level instead of here!
+# TODO: Remove this scope entirely in NixOS 26.11.
 makeScopeWithSplicing' {
   otherSplices = generateSplicesForMkScope "xfce";
   f = (
@@ -19,7 +21,9 @@ makeScopeWithSplicing' {
     }
     // lib.optionalAttrs config.allowAliases {
       #### ALIASES
-      genericUpdater = throw "xfce.genericUpdater has been removed: use pkgs.genericUpdater directly"; # added 2025-12-22
+      genericUpdater = throw "‘xfce.genericUpdater’ has been removed: use ‘pkgs.genericUpdater’ directly"; # added 2025-12-22
+      xinitrc = throw "‘xfce.xinitrc’ has been removed: use ‘pkgs.xfce4-session.xinitrc’ directly"; # added 2025-12-28
+      thunar-bare = throw "‘xfce.thunar-bare’ has been removed: use ‘pkgs.thunar-unwrapped’ directly"; # added 2025-12-28
 
       mkXfceDerivation = lib.warnOnInstantiate ''
         xfce.mkXfceDerivation has been deprecated, please use stdenv.mkDerivation
