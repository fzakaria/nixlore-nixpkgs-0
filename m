From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mesa: 26.2.6 -> 26.3.0
Date: Tue, 10 Nov 2026 08:00:22 +0000
Message-ID: <585982.patch.1eebd1524576@nixpkgs.nixlore.dev>
In-Reply-To: <585982@nixpkgs.nixlore.dev>
References: <585982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585982/commits/1eebd1524576432e125e525a83eec1272540711c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/common.nix  | 4 ++--
 pkgs/development/libraries/mesa/darwin.nix  | 1 -
 pkgs/development/libraries/mesa/default.nix | 3 ++-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/mesa/common.nix b/pkgs/development/libraries/mesa/common.nix
index bf919bfe0f6b..8bf0d64946ed 100644
--- a/pkgs/development/libraries/mesa/common.nix
+++ b/pkgs/development/libraries/mesa/common.nix
@@ -5,14 +5,14 @@
 # nix build .#legacyPackages.aarch64-darwin.mesa
 rec {
   pname = "mesa";
-  version = "26.2.6";
+  version = "26.3.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mesa";
     repo = "mesa";
     rev = "mesa-${version}";
-    hash = "sha256-KLxreUlTLbbMSzwUS1gCuzTQuwQ824J8yHy9xsbokfY=";
+    hash = "sha256-3zDo+E/NFjS5qgKiyoTdfSClhaI2TC9M2JEVHzxt+NY=";
   };
 
   meta = {
diff --git a/pkgs/development/libraries/mesa/darwin.nix b/pkgs/development/libraries/mesa/darwin.nix
index c0376c69cb2b..0b65f5edba06 100644
--- a/pkgs/development/libraries/mesa/darwin.nix
+++ b/pkgs/development/libraries/mesa/darwin.nix
@@ -36,7 +36,6 @@
     "kosmickrisp" # Vulkan on Metal
   ],
   vulkanLayers ? [
-    "anti-lag"
     "intel-nullhw"
     "overlay"
     "screenshot"
diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index f2381d896cd1..7f2311597a7e 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -34,6 +34,7 @@
   stdenv,
   udev,
   valgrind-light,
+  venus-protocol,
   vulkan-loader,
   wayland,
   wayland-protocols,
@@ -105,7 +106,6 @@
     "wayland"
   ],
   vulkanLayers ? [
-    "anti-lag"
     "device-select"
     "intel-nullhw"
     "overlay"
@@ -291,6 +291,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.python # for shebang
     spirv-llvm-translator
     udev
+    venus-protocol
     vulkan-loader
     wayland
     wayland-protocols
