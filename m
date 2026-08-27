From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/wivrn: remove unnecessary default service environment variables
Date: Thu, 27 Aug 2026 13:17:10 +0000
Message-ID: <557049.patch.fbc243e68b31@nixpkgs.nixlore.dev>
In-Reply-To: <557049@nixpkgs.nixlore.dev>
References: <557049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557049/commits/fbc243e68b31ee095c22128c8cb4ae7d5319a5b9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

XRT_COMPOSITOR_LOG=debug is particularly annoying, since it causes
a lot of log spam every frame.

(cherry picked from commit 13a8f1e55a334a01a6a3d09eeb045d625f1b5059)
---
 nixos/modules/services/video/wivrn.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
index 82e356d419d4..a47829280346 100644
--- a/nixos/modules/services/video/wivrn.nix
+++ b/nixos/modules/services/video/wivrn.nix
@@ -189,11 +189,6 @@ in
         wivrn = {
           description = "WiVRn XR runtime service";
           environment = recursiveUpdate {
-            # Default options
-            # https://gitlab.freedesktop.org/monado/monado/-/blob/598080453545c6bf313829e5780ffb7dde9b79dc/src/xrt/targets/service/monado.in.service#L12
-            XRT_COMPOSITOR_LOG = "debug";
-            XRT_PRINT_OPTIONS = "on";
-            IPC_EXIT_ON_DISCONNECT = "off";
             PRESSURE_VESSEL_IMPORT_OPENXR_1_RUNTIMES = mkIf cfg.steam.importOXRRuntimes "1";
           } cfg.monadoEnvironment;
           # WiVRn scans for .desktop files in $XDG_DATA_DIRS for the application launcher,
