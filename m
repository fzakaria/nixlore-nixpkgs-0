From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] xterm: add booxter as maintainer
Date: Sat, 24 Oct 2026 05:56:41 +0000
Message-ID: <578179.patch.9ff5965162ba@nixpkgs.nixlore.dev>
In-Reply-To: <578179@nixpkgs.nixlore.dev>
References: <578179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578179/commits/9ff5965162baf43a93ff0a130d84d307a5ec8b79
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/xterm.nix | 2 ++
 pkgs/by-name/xt/xterm/package.nix                     | 1 +
 2 files changed, 3 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/xterm.nix b/nixos/modules/services/x11/desktop-managers/xterm.nix
index c4db014db796..e4468f1d9bca 100644
--- a/nixos/modules/services/x11/desktop-managers/xterm.nix
+++ b/nixos/modules/services/x11/desktop-managers/xterm.nix
@@ -15,6 +15,8 @@ let
 in
 
 {
+  meta.maintainers = [ maintainers.booxter ];
+
   options = {
 
     services.xserver.desktopManager.xterm.enable = mkOption {
diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index 20ff4cec75d2..38898c3badff 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -135,5 +135,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = with lib.platforms; linux ++ darwin;
     changelog = "https://invisible-island.net/xterm/xterm.log.html#xterm_${finalAttrs.version}";
     mainProgram = "xterm";
+    maintainers = [ lib.maintainers.booxter ];
   };
 })
