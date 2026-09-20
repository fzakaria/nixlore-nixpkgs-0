From: "Daniel Hancock" <dhancock@camelot.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cosmic-comp: add xrdb to PATH when built with Xwayland support
Date: Sun, 20 Sep 2026 13:23:21 +0000
Message-ID: <565236.patch.d04cdd859c37@nixpkgs.nixlore.dev>
In-Reply-To: <565236@nixpkgs.nixlore.dev>
References: <565236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565236/commits/d04cdd859c37aa624e6760c3e60caf19cfd3fcd7
X-GitHub-Login: Pheoxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cosmic-comp spawns `xrdb -merge` to set Xcursor.size/Xcursor.theme on the
Xwayland display (src/xwayland.rs, pop-os/cosmic-comp#1976). It is not on
the compositor's PATH in nixpkgs, so it logs "`xrdb` not found, cannot
update Xresources." at Xwayland start and X11 clients (Steam, Wine/Proton
games) fall back to libXcursor's screen-derived default, rendering cursors
at roughly twice the compositor's size.

Wrap the binary with xrdb on PATH, the same way cosmic-greeter gets
cosmic-randr (#448844), behind a `withXWayland` argument (default true)
so builds without Xwayland do not pull it in.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/co/cosmic-comp/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
index ae79a697937b..06088236215f 100644
--- a/pkgs/by-name/co/cosmic-comp/package.nix
+++ b/pkgs/by-name/co/cosmic-comp/package.nix
@@ -12,10 +12,12 @@
   seatd,
   udev,
   systemd,
+  xrdb,
   nix-update-script,
   nixosTests,
 
   useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  withXWayland ? true,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -60,6 +62,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   dontCargoInstall = true;
 
+  # With Xwayland, cosmic-comp calls out to `xrdb -merge` to set
+  # `Xcursor.size` and `Xcursor.theme` for X11 clients (src/xwayland.rs,
+  # upstream pop-os/cosmic-comp#1976). Without it on PATH it logs
+  # "`xrdb` not found, cannot update Xresources." and X11 clients fall back
+  # to libXcursor's screen-derived default cursor size.
+  preFixup = lib.optionalString withXWayland ''
+    libcosmicAppWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ xrdb ]})
+  '';
+
   passthru = {
     tests = {
       inherit (nixosTests)
