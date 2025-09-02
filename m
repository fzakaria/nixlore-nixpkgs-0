From: "Notarin Steele" <424c414e4b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wayfire: 0.9.0 -> 0.10.0
Date: Tue, 02 Sep 2025 06:47:41 +0000
Message-ID: <439439.patch.1c1009114f15@nixpkgs.nixlore.dev>
In-Reply-To: <439439@nixpkgs.nixlore.dev>
References: <439439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439439/commits/1c1009114f15059b69eba1cc932732b3fa3e3852
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solves #437615

Co-authored-by: fmbearmf <77757734+fmbearmf@users.noreply.github.com>
---
 .../window-managers/wayfire/default.nix         | 17 +++++++++++++----
 pkgs/top-level/all-packages.nix                 |  2 +-
 2 files changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
index be4dff33036d..fe6cced533c9 100644
--- a/pkgs/applications/window-managers/wayfire/default.nix
+++ b/pkgs/applications/window-managers/wayfire/default.nix
@@ -22,20 +22,22 @@
   wayland-scanner,
   wlroots,
   pango,
-  nlohmann_json,
   xorg,
+  yyjson,
+  libxml2,
+  vulkan-headers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wayfire";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "WayfireWM";
     repo = "wayfire";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-xQZ4/UE66IISZQLl702OQXAAr8XmEsA4hJwB7aXua+E=";
+    hash = "sha256-rnrcuikfRPnIfIkmKUIRh8Sm+POwFLzaZZMAlmeBdjY=";
   };
 
   nativeBuildInputs = [
@@ -55,7 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     wayland-protocols
     xorg.xcbutilwm
-    nlohmann_json
+    yyjson
+    libxml2
+    vulkan-headers
   ];
 
   propagatedBuildInputs = [
@@ -71,6 +75,11 @@ stdenv.mkDerivation (finalAttrs: {
     doctest
   ];
 
+  postPatch = ''
+    substituteInPlace plugins/common/wayfire/plugins/common/cairo-util.hpp \
+      --replace "<drm_fourcc.h>" "<libdrm/drm_fourcc.h>"
+  '';
+
   # CMake is just used for finding doctest.
   dontUseCmakeConfigure = true;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0907b9121b65..0b6a336a1dd0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13517,7 +13517,7 @@ with pkgs;
   };
 
   wayfire = callPackage ../applications/window-managers/wayfire/default.nix {
-    wlroots = wlroots_0_17;
+    wlroots = wlroots_0_19;
   };
   wf-config = callPackage ../applications/window-managers/wayfire/wf-config.nix { };
 
