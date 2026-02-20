From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway-unwrapped: fix build on FreeBSD
Date: Fri, 20 Feb 2026 21:04:08 +0000
Message-ID: <492582.patch.1be792485cfd@nixpkgs.nixlore.dev>
In-Reply-To: <492582@nixpkgs.nixlore.dev>
References: <492582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492582/commits/1be792485cfdd3b036f66e5efa7ef8f2efb7b66a
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sway-unwrapped/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/sway-unwrapped/package.nix b/pkgs/by-name/sw/sway-unwrapped/package.nix
index c24592fecc8f..0739dbc850a5 100644
--- a/pkgs/by-name/sw/sway-unwrapped/package.nix
+++ b/pkgs/by-name/sw/sway-unwrapped/package.nix
@@ -23,6 +23,7 @@
   wlroots_0_19,
   wayland-protocols,
   libdrm,
+  evdev-proto,
   nixosTests,
   # Used by the NixOS module:
   isNixOS ? false,
@@ -97,6 +98,9 @@ stdenv.mkDerivation (finalAttrs: {
     libdrm
     (wlroots_0_19.override { inherit (finalAttrs) enableXWayland; })
   ]
+  ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+    evdev-proto
+  ]
   ++ lib.optionals finalAttrs.enableXWayland [
     libxcb-wm
   ];
@@ -134,7 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://swaywm.org";
     changelog = "https://github.com/swaywm/sway/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
     maintainers = with lib.maintainers; [
       synthetica
     ];
