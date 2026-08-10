From: "Mr. why" <silicalet@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qq: fix Wayland backend selection
Date: Mon, 10 Aug 2026 08:33:40 +0000
Message-ID: <551049.patch.001e79a3580d@nixpkgs.nixlore.dev>
In-Reply-To: <551049@nixpkgs.nixlore.dev>
References: <551049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551049/commits/001e79a3580dd1b9581546f8937213ee2e37cc38
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QQ rejects ozone-platform=auto. Select Wayland explicitly when the existing NIXOS_OZONE_WL and WAYLAND_DISPLAY guards are enabled.

Assisted-by: Oh My Pi (GPT-5.6)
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
