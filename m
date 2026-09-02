From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] espanso: add kdotool for wayland for App-Specific configurations in KDE-Wayland distros
Date: Wed, 02 Sep 2026 20:18:02 +0000
Message-ID: <559275.patch.00d09c018568@nixpkgs.nixlore.dev>
In-Reply-To: <559275@nixpkgs.nixlore.dev>
References: <559275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559275/commits/00d09c018568c10486f2cb41e185f98a3101b674
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/espanso/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
index cfdd67243e55..b542ea65ce3a 100644
--- a/pkgs/by-name/es/espanso/package.nix
+++ b/pkgs/by-name/es/espanso/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   kdePackages,
   dbus,
+  kdotool,
   libx11,
   libxcb,
   libxi,
@@ -125,6 +126,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
                 setxkbmap
               ]
               ++ lib.optionals waylandSupport [
+                kdotool
                 wl-clipboard
               ]
               ++ lib.optionals x11Support [
