From: "Daaboulex" <39669593+Daaboulex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangohud: use upstream Vulkan layer names
Date: Tue, 24 Nov 2026 22:39:12 +0000
Message-ID: <592721.patch.45cc51d3998d@nixpkgs.nixlore.dev>
In-Reply-To: <592721@nixpkgs.nixlore.dev>
References: <592721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592721/commits/45cc51d3998df477cc675139e29221318fd8ef0d
X-GitHub-Login: Daaboulex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking up some issues regarding MangoHud: I was trying to get
MAKO, a frame generation tool, to work on my system, and noticed it
could not find MangoHud because it looks for the original layer names.

nixpkgs patched these names in #231874, adding the bitness (`_64`,
`_32`) to the layer name to make it work back then. Since MangoHud
v0.7.0 this is fixed upstream, so we can remove this patch, and tools
that rely on MangoHud's original names don't need to be hand maintained
on Nix. This aligns nixpkgs with upstream, so applications built for
other distros don't each need a patch in nixpkgs. That's why I propose
this fix.

References:
- #230978
- #231874
- flightlessmango/MangoHud@5754ca13ee2cdf19a76b4fc79dd914a58d6371f5
- Daaboulex/mako-nix#2

Assisted-by: Claude Code (Claude Opus 5.5)
---
 doc/release-notes/rl-2705.section.md |  3 ++-
 pkgs/by-name/ma/mangohud/package.nix | 16 +---------------
 2 files changed, 3 insertions(+), 16 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 726bae1b482c..8fbafa57b9c2 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -9,7 +9,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
+  Configurations that name these layers in `VK_INSTANCE_LAYERS`, `VK_LOADER_LAYERS_ENABLE`, `VK_LOADER_LAYERS_DISABLE` or a Vulkan loader settings file need the new names.
 
 ## Other Notable Changes {#sec-nixpkgs-release-27.05-notable-changes}
 
diff --git a/pkgs/by-name/ma/mangohud/package.nix b/pkgs/by-name/ma/mangohud/package.nix
index f8536a4eb243..b194204d60c5 100644
--- a/pkgs/by-name/ma/mangohud/package.nix
+++ b/pkgs/by-name/ma/mangohud/package.nix
@@ -226,21 +226,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postFixup =
-    let
-      archMap = {
-        "x86_64-linux" = "x86_64";
-        "i686-linux" = "x86";
-      };
-      layerPlatform = archMap."${stdenv.hostPlatform.system}" or null;
-    in
-    # We need to give the different layers separate names or else the loader
-    # might try the 32-bit one first, fail and not attempt to load the 64-bit
-    # layer under the same name.
-    lib.optionalString (layerPlatform != null) ''
-      substituteInPlace $out/share/vulkan/implicit_layer.d/MangoHud.${layerPlatform}.json \
-        --replace-fail "VK_LAYER_MANGOHUD_overlay" "VK_LAYER_MANGOHUD_overlay_${toString stdenv.hostPlatform.parsed.cpu.bits}"
-    ''
-    + lib.optionalString nvidiaSupport ''
+    lib.optionalString nvidiaSupport ''
       # Add OpenGL driver and libXNVCtrl paths to RUNPATH to support NVIDIA cards
       addDriverRunpath "$out/lib/mangohud/libMangoHud.so"
       patchelf --add-rpath ${libXNVCtrl}/lib "$out/lib/mangohud/libMangoHud.so"
