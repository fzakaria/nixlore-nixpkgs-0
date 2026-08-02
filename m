From: "so1ve" <58381667+so1ve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qq: explicitly set ozone-platform for latest qq
Date: Sun, 02 Aug 2026 11:46:51 +0000
Message-ID: <548395.patch.df6d74a4548f@nixpkgs.nixlore.dev>
In-Reply-To: <548395@nixpkgs.nixlore.dev>
References: <548395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548395/commits/df6d74a4548f59094dc5457621303c266dd48c12
X-GitHub-Login: so1ve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QQ recently bumped Electron to v40. Fixed the flag to enforce wayland instead of x11
---
 pkgs/by-name/qq/qq/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
index fe372117e064..d70762d0a2cc 100644
--- a/pkgs/by-name/qq/qq/package.nix
+++ b/pkgs/by-name/qq/qq/package.nix
@@ -190,7 +190,7 @@ else
               libuuid
             ]
           }" \
-          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
+          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
           --add-flags ${lib.escapeShellArg commandLineArgs} \
           "''${gappsWrapperArgs[@]}" ${lib.optionalString disableAutoUpdate ''
             \
