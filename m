From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] xfce: Remove old aliases
Date: Tue, 23 Dec 2025 14:18:54 +0000
Message-ID: <473588.patch.45d79792a2bd@nixpkgs.nixlore.dev>
In-Reply-To: <473588@nixpkgs.nixlore.dev>
References: <473588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473588/commits/45d79792a2bd9d21c1f2e9a1606483a8354128a2
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/default.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 18df33389d05..50f81008705a 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -160,9 +160,6 @@ makeScopeWithSplicing' {
     }
     // lib.optionalAttrs config.allowAliases {
       #### ALIASES
-
-      automakeAddFlags = throw "xfce.automakeAddFlags has been removed: this setup-hook is no longer used in Nixpkgs"; # added 2024-03-24
-
       genericUpdater = throw "xfce.genericUpdater has been removed: use pkgs.genericUpdater directly"; # added 2025-12-22
 
       mkXfceDerivation = lib.warnOnInstantiate ''
@@ -172,19 +169,10 @@ makeScopeWithSplicing' {
         to your configureFlags.
       '' (callPackage ./mkXfceDerivation.nix { }); # added 2025-12-22
 
-      xinitrc = self.xfce4-session.xinitrc; # added 2019-11-04
-
-      thunar-bare = self.thunar-unwrapped; # added 2019-11-04
-
       xfce4-datetime-plugin = throw ''
         xfce4-datetime-plugin has been removed: this plugin has been merged into the xfce4-panel's built-in clock
         plugin and thus no longer maintained upstream, see https://gitlab.xfce.org/xfce/xfce4-panel/-/issues/563.
       ''; # Added 2025-05-20
-
-      xfce4-embed-plugin = throw "xfce4-embed-plugin has been removed, as it was broken"; # Added 2024-07-15
-
-      xfce4-hardware-monitor-plugin = throw "xfce.xfce4-hardware-monitor-plugin has been removed: abandoned by upstream and does not build"; # added 2023-01-15
-      xfce4-namebar-plugin = throw "xfce.xfce4-namebar-plugin has been removed: abandoned by upstream and does not build"; # added 2024-05-08
     }
   );
 }
