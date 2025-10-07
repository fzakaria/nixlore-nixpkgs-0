From: "Kajus Naujokaitis" <kajus.naujokaitis@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/cosmic: add missing dependencies
Date: Tue, 07 Oct 2025 09:16:39 +0000
Message-ID: <449426.patch.fdf261415571@nixpkgs.nixlore.dev>
In-Reply-To: <449426@nixpkgs.nixlore.dev>
References: <449426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449426/commits/fdf261415571131a533382b99995bb13036d37d8
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- added missing dependencies for some cosmic tools
  - cosmic-settings network page
    'networkmanagerapplet' for 'nm-connection-editor'
  - cosmic-settings-daemon
    'pulseaudio' for 'pactl'
    'glib' for 'gsettings'
---
 nixos/modules/services/desktop-managers/cosmic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index 342e1d7e3d5a..4a3e6982b933 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -89,10 +89,13 @@ in
           cosmic-screenshot
           cosmic-term
           cosmic-wallpapers
+          glib
           hicolor-icon-theme
+          networkmanagerapplet
           playerctl
           pop-icon-theme
           pop-launcher
+          pulseaudio
           xdg-user-dirs
         ]
         ++ lib.optionals config.services.flatpak.enable [
