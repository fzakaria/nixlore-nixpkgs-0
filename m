From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brave{,-origin}: remove the Vulkan driver path workaround
Date: Sat, 03 Oct 2026 09:01:13 +0000
Message-ID: <569716.patch.70671975bc6b@nixpkgs.nixlore.dev>
In-Reply-To: <569716@nixpkgs.nixlore.dev>
References: <569716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569716/commits/70671975bc6b121ecd8deb2f24e155f8384d29e0
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs Vulkan loader now supplies its own NixOS driver-manifest
search directory. Drop the XDG_DATA_DIRS prefix needed by the bundled
loader, along with its unused argument. Keep the Vulkan feature option.
---
 pkgs/applications/networking/browsers/brave/make-brave.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
index a666b3fb090c..50cfb1f515a8 100644
--- a/pkgs/applications/networking/browsers/brave/make-brave.nix
+++ b/pkgs/applications/networking/browsers/brave/make-brave.nix
@@ -89,7 +89,6 @@
   enableVideoAcceleration ? libvaSupport,
   # For Vulkan support (--enable-features=Vulkan); disabled by default as it seems to break VA-API
   vulkanSupport ? false,
-  addDriverRunpath,
   enableVulkan ? vulkanSupport,
 }:
 
@@ -311,9 +310,6 @@ stdenv.mkDerivation {
         --add-flags "--disable-features=${strings.concatStringsSep "," disableFeatures}"
       ''}
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto}}"
-      ${optionalString vulkanSupport ''
-        --prefix XDG_DATA_DIRS  : "${addDriverRunpath.driverLink}/share"
-      ''}
       --add-flags ${escapeShellArg commandLineArgs}
     )
   '';
