From: "Simon Gardling" <titaniumtown@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/recyclarr: resync on config change
Date: Tue, 14 Apr 2026 02:38:19 +0000
Message-ID: <509798.patch.8cca97bc63d6@nixpkgs.nixlore.dev>
In-Reply-To: <509798@nixpkgs.nixlore.dev>
References: <509798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509798/commits/8cca97bc63d6861c69bfc2021c7f2241e386576f
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2605.section.md | 2 ++
 nixos/modules/services/misc/recyclarr.nix         | 9 +++++++++
 2 files changed, 11 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index e7c7d13e1c0a..dd046220f8e0 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -305,6 +305,8 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- The [recyclarr](#opt-services.recyclarr.enable) module now automatically triggers an immediate sync when the NixOS-level configuration changes during activation instead of waiting for the next scheduled run.
+
 - [hardware.xpadneo](#opt-hardware.xpadneo.enable) now supports configuring kernel module parameters via a freeform [settings](#opt-hardware.xpadneo.settings) option, with convenience options for [rumble attenuation](#opt-hardware.xpadneo.rumbleAttenuation) and [controller quirks](#opt-hardware.xpadneo.quirks).
 
 - Wine has been updated to the 11.0 branch. Please check the [upstream announcement](https://gitlab.winehq.org/wine/wine/-/releases/wine-11.0) for more details.
diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
index 8ee6f3d53546..969184639b46 100644
--- a/nixos/modules/services/misc/recyclarr.nix
+++ b/nixos/modules/services/misc/recyclarr.nix
@@ -151,7 +151,16 @@ in
         OnCalendar = cfg.schedule;
         Persistent = true;
         RandomizedDelaySec = "5m";
+
+        # Trigger recyclarr to apply configuration changes when the
+        # timer is restarted.
+        OnActiveSec = "5s";
       };
+
+      # When the config is changed, the timer should be triggered via
+      # restarting the timer and firing OnActiveSec. This ensures that
+      # a NixOS activation will immediately enforce the new config changes.
+      unitConfig.X-ConfigHash = builtins.hashString "sha256" (builtins.toJSON cfg.configuration);
     };
   };
 
