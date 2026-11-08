From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] heroic-unwrapped: apply Wayland flags without NIXOS_OZONE_WL
Date: Sun, 08 Nov 2026 02:46:20 +0000
Message-ID: <584805.patch.48d190fdac4f@nixpkgs.nixlore.dev>
In-Reply-To: <584805@nixpkgs.nixlore.dev>
References: <584805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584805/commits/48d190fdac4f18caedd0a4be3edb6f64c78dc747
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron >= 38 runs natively on Wayland by default, so gate the window
decoration and IME flags on WAYLAND_DISPLAY only and drop the redundant
--ozone-platform-hint=auto.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/he/heroic-unwrapped/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index 6f16301b2773..2cd14b02baa4 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -154,7 +154,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--add-flags"
     "${placeholder "out"}/share/heroic/resources/app.asar"
     "--add-flags"
-    "\${NIXOS_OZONE_WL:+\${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+    # Electron >= 38 runs natively on Wayland by default, so don't gate on NIXOS_OZONE_WL.
+    "\${WAYLAND_DISPLAY:+--enable-features=WaylandWindowDecorations --enable-wayland-ime=true}"
   ]
   ++ lib.optionals stdenv.hostPlatform.isx86_64 [
     "--suffix"
