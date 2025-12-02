From: "Evelyn Chance" <6444703+drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] services.desktopManager.cosmic: enable niri session
Date: Tue, 02 Dec 2025 22:10:33 +0000
Message-ID: <467290.patch.57b9702a72da@nixpkgs.nixlore.dev>
In-Reply-To: <467290@nixpkgs.nixlore.dev>
References: <467290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467290/commits/57b9702a72dafe8a1e0e62c17b2bfcd11aad6972
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/cosmic.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index 4a3e6982b933..9e317ec04723 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -50,6 +50,10 @@ in
     services.desktopManager.cosmic = {
       enable = lib.mkEnableOption "COSMIC desktop environment";
 
+      extraSessions.niri.enable = lib.mkEnableOption "niri support for the COSMIC session" // {
+        default = false;
+      };
+
       showExcludedPkgsWarning = lib.mkEnableOption "the warning for excluding core packages" // {
         default = true;
       };
@@ -102,6 +106,10 @@ in
           # User may have Flatpaks enabled but might not want the `cosmic-store` package.
           cosmic-store
         ]
+        ++ lib.optionals cfg.extraSessions.niri.enable [
+          # User may be passing `cosmic-ext-alternative-startup` store path directly in their compositor config rather than relying on it being in $PATH
+          cosmic-ext-alternative-startup
+        ]
       )
     ) config.environment.cosmic.excludePackages;
 
@@ -148,7 +156,10 @@ in
     security.polkit.enable = true;
     security.rtkit.enable = true;
     services.accounts-daemon.enable = true;
-    services.displayManager.sessionPackages = [ pkgs.cosmic-session ];
+    services.displayManager.sessionPackages = [
+      pkgs.cosmic-session
+    ]
+    ++ lib.optional cfg.extraSessions.niri.enable pkgs.cosmic-ext-extra-sessions;
     services.libinput.enable = true;
     services.upower.enable = true;
     # Required for screen locker
