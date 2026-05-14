From: "LucasOe" <github@lucasoe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] bottles-unwrapped: fix vulkan detection by adding vulkan-tools
Date: Thu, 14 May 2026 23:19:38 +0000
Message-ID: <520257.patch.125cefdb07fc@nixpkgs.nixlore.dev>
In-Reply-To: <520257@nixpkgs.nixlore.dev>
References: <520257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520257/commits/125cefdb07fc0ad888ea9467b3df3010e1a2df45
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bottles 63.1 detects Vulkan support using `vulkaninfo` at runtime.
Provide `vulkan-tools` so Vulkan detection works correctly.

Ref: bottlesdevs/Bottles@fda2486ca1d978384da3ff4a701bfd2a8e6c3744
---
 pkgs/by-name/bo/bottles-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index a5b1153baeb7..c242aa12aa73 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -24,6 +24,7 @@
   gamescope,
   mangohud,
   vkbasalt-cli,
+  vulkan-tools,
   vmtouch,
   libportal,
   nix-update-script,
@@ -103,6 +104,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       xdpyinfo
       imagemagick
       vkbasalt-cli
+      vulkan-tools
 
       gamemode
       gamescope
