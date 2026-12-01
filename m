From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcumgr-client: 0.0.9 -> 0.1.0
Date: Tue, 01 Dec 2026 23:21:54 +0000
Message-ID: <596331.patch.54c954f97339@nixpkgs.nixlore.dev>
In-Reply-To: <596331@nixpkgs.nixlore.dev>
References: <596331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596331/commits/54c954f973392b50d3a670bcaa979559325e34c8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version adds a BLE transport (btleplug over BlueZ). On Linux, the
BLE transport links to libdbus-1. Thus, add dbus to buildInputs on
Linux.

Changelog: https://github.com/vouch-opensource/mcumgr-client/releases/tag/v0.1.0
Diff: https://github.com/vouch-opensource/mcumgr-client/compare/v0.0.9...v0.1.0

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit e66e35ce156f85b354882aa5e3789a0ae9b15a1a)
---
 pkgs/by-name/mc/mcumgr-client/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mc/mcumgr-client/package.nix b/pkgs/by-name/mc/mcumgr-client/package.nix
index 4a8e6e917fd5..3e042965a52e 100644
--- a/pkgs/by-name/mc/mcumgr-client/package.nix
+++ b/pkgs/by-name/mc/mcumgr-client/package.nix
@@ -5,27 +5,31 @@
   nix-update-script,
   pkg-config,
   udev,
+  dbus,
   stdenv,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mcumgr-client";
-  version = "0.0.9";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "vouch-opensource";
     repo = "mcumgr-client";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IbjWJ4AEUxIvj3gSyz7w4q0DL1q2u0q2JO8O+I5qXnY=";
+    hash = "sha256-NFoG/6gZhAsHcf3tdDZ4D8tbWvBOUZpQkDmtOQmvKuI=";
   };
 
-  cargoHash = "sha256-V8o89jGqjxJPVIQIh6IbnahXVMktT2gZg/5H+Sr0ogQ=";
+  cargoHash = "sha256-RVc9N/jVCWrgbdpKF9iuKbhUxi5sq7j6Pg+z0tJSSlE=";
 
   passthru.updateScript = nix-update-script { };
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ udev ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    dbus
+    udev
+  ];
 
   meta = {
     description = "Client for mcumgr commands";
