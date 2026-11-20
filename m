From: "Wies Brone" <wiesbrone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modrinth-app: add vulkan-loader, wayland and libxkbcommon to runtime libraries
Date: Fri, 20 Nov 2026 15:41:01 +0000
Message-ID: <590892.patch.9e38e7414677@nixpkgs.nixlore.dev>
In-Reply-To: <590892@nixpkgs.nixlore.dev>
References: <590892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590892/commits/9e38e7414677a9851c825fc7f936cc8b5eb352d7
X-GitHub-Login: WiesB-2261568
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/mo/modrinth-app/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
index 101823c808b9..385620608668 100644
--- a/pkgs/by-name/mo/modrinth-app/package.nix
+++ b/pkgs/by-name/mo/modrinth-app/package.nix
@@ -20,10 +20,13 @@
   libGL,
   libjack2,
   libpulseaudio,
+  libxkbcommon,
   modrinth-app-unwrapped,
   pipewire,
   symlinkJoin,
   udev,
+  vulkan-loader,
+  wayland,
   wrapGAppsHook3,
   libxxf86vm,
   libxrandr,
@@ -63,8 +66,13 @@ symlinkJoin {
       libxrandr
       libxxf86vm
 
+      # sdl3 (Minecraft 26.x)
+      libxkbcommon
+      wayland
+
       # lwjgl
       (lib.getLib stdenv.cc.cc)
+      vulkan-loader # Minecraft 26.x Vulkan backend
 
       # narrator support
       flite
