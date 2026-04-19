From: "FlameFlag" <github@flameflag.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv-unwrapped: set `dontVersionCheck = true;` for darwin
Date: Sun, 19 Apr 2026 05:07:55 +0000
Message-ID: <511309.patch.d4bedb6fc53a@nixpkgs.nixlore.dev>
In-Reply-To: <511309@nixpkgs.nixlore.dev>
References: <511309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511309/commits/d4bedb6fc53aa6bdbe16baa8689c353726e79ea2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 44bd0f5ce4980dcced82e853126598506bc48612)
---
 pkgs/applications/video/mpv/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 7c94002a814b..0575faa14f30 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -288,6 +288,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   doInstallCheck = true;
 
+  # On macOS, mpv --version initializes the full Cocoa app framework and
+  # connects to the window server, which hangs in a headless build environment
+  dontVersionCheck = stdenv.hostPlatform.isDarwin;
+
   passthru = {
     inherit
       # The wrapper consults luaEnv and lua.version
