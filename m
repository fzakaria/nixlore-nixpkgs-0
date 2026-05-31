From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprlandPlugins.hyprgrass: 0.8.2-unstable-2025-10-08 -> 0.8.2-unstable-2026-05-18
Date: Sun, 31 May 2026 20:45:43 +0000
Message-ID: <526498.patch.57fa70467e70@nixpkgs.nixlore.dev>
In-Reply-To: <526498@nixpkgs.nixlore.dev>
References: <526498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526498/commits/57fa70467e70825b3b2a8bc81c28c4ece0e7344b
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprland-plugins/hyprgrass.nix      | 18 +++++++++++++-----
 pkgs/by-name/wf/wf-touch/package.nix           |  8 ++++----
 2 files changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprgrass.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprgrass.nix
index 7d0fbc2f1e16..37d713d81a79 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprgrass.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprgrass.nix
@@ -12,28 +12,36 @@
 
 mkHyprlandPlugin {
   pluginName = "hyprgrass";
-  version = "0.8.2-unstable-2025-10-08";
+  version = "0.8.2-unstable-2026-05-18";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "horriblename";
     repo = "hyprgrass";
-    rev = "fdfa60d464a18ae20b7a7bc63c0d2336f37c164b";
-    hash = "sha256-2Y2D2wuNqSldprawq8BSca90gSYSR5ZKL5ZW2YAV2F8=";
+    rev = "c9968ba79b3537eff127d6ab6df767d76f17544a";
+    hash = "sha256-rVLdIs67in1fhaatayWrLu+kCOJ0cveKze/BRjYtxRw=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
-    doctest
     meson
     ninja
   ];
 
-  buildInputs = [ wf-touch ];
+  buildInputs = [
+    doctest
+    wf-touch
+  ];
 
   dontUseCmakeConfigure = true;
 
   doCheck = true;
 
+  enableParallelBuilding = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
diff --git a/pkgs/by-name/wf/wf-touch/package.nix b/pkgs/by-name/wf/wf-touch/package.nix
index c0afb5ab774b..71426506d66c 100644
--- a/pkgs/by-name/wf/wf-touch/package.nix
+++ b/pkgs/by-name/wf/wf-touch/package.nix
@@ -14,15 +14,15 @@
 
 stdenv.mkDerivation {
   pname = "wf-touch";
-  version = "0-unstable-2025-02-11";
+  version = "0-unstable-2021-03-19";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "WayfireWM";
     repo = "wf-touch";
-    rev = "093d8943df03cc8a2667990a065513c1bf2b57e0";
-    hash = "sha256-gEBwXTd42UePgxI8rYmdLBF6cVagmtVANYzeleq0c7s=";
+    rev = "8974eb0f6a65464b63dd03b842795cb441fb6403";
+    hash = "sha256-MjsYeKWL16vMKETtKM5xWXszlYUOEk3ghwYI85Lv4SE=";
   };
 
   strictDeps = true;
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
   mesonBuildType = "release";
 
   postPatch = ''
-    # doctest is header-only, fix the meson build to not try to link against a library
+    # doctest is header-only, fix the meson build to not try to link against the library
     substituteInPlace meson.build \
       --replace-fail "doctest = dependency('doctest', required: get_option('tests'))" \
       "doctest = declare_dependency(include_directories: include_directories('${doctest}/include'))"
