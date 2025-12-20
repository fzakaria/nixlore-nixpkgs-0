From: "atinba" <atin4@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ly: Add session_log path to ly default config
Date: Sat, 20 Dec 2025 14:19:05 +0000
Message-ID: <472717.patch.84e16a5d85be@nixpkgs.nixlore.dev>
In-Reply-To: <472717@nixpkgs.nixlore.dev>
References: <472717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472717/commits/84e16a5d85be91c9bb6031132262ed23e202cd56
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/ly.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index d9505c440a43..87cb986f93d3 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -45,6 +45,7 @@ let
     xauth_cmd = lib.optionalString xcfg.enable "${pkgs.xorg.xauth}/bin/xauth";
     x_cmd = lib.optionalString xcfg.enable xserverWrapper;
     setup_cmd = dmcfg.sessionData.wrapper;
+    session_log = ".local/state/ly-session.log";
   };
 
   finalConfig = defaultConfig // cfg.settings;
