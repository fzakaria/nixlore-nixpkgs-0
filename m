From: "iljasrb" <173992839+iljasrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] scenefx: 0.4.1 as scenefx_0_4
Date: Fri, 17 Jul 2026 13:20:32 +0000
Message-ID: <542944.patch.88f3d205bb47@nixpkgs.nixlore.dev>
In-Reply-To: <542944@nixpkgs.nixlore.dev>
References: <542944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542944/commits/88f3d205bb477ea49aeee53223798a3bfd3ea862
X-GitHub-Login: iljasrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scenefx/0_4.nix | 72 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  7 ++++
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/sc/scenefx/0_4.nix

diff --git a/pkgs/by-name/sc/scenefx/0_4.nix b/pkgs/by-name/sc/scenefx/0_4.nix
new file mode 100644
index 000000000000..0b0466ea1f43
--- /dev/null
+++ b/pkgs/by-name/sc/scenefx/0_4.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  wlroots_0_19,
+  scdoc,
+  pkg-config,
+  wayland,
+  libdrm,
+  libxkbcommon,
+  pixman,
+  wayland-protocols,
+  libGL,
+  libgbm,
+  libxcb,
+  libxcb-wm,
+  validatePkgConfig,
+  testers,
+  wayland-scanner,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "scenefx";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "wlrfx";
+    repo = "scenefx";
+    tag = finalAttrs.version;
+    hash = "sha256-XD5EcquaHBg5spsN06fPHAjVCb1vOMM7oxmjZZ/PxIE=";
+  };
+
+  strictDeps = true;
+
+  depsBuildBuild = [ pkg-config ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    scdoc
+    validatePkgConfig
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    libdrm
+    libGL
+    libxkbcommon
+    libgbm
+    libxcb
+    libxcb-wm
+    pixman
+    wayland
+    wayland-protocols
+    wlroots_0_19
+  ];
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  meta = {
+    description = "Drop-in replacement for the wlroots scene API that allows wayland compositors to render surfaces with eye-candy effects";
+    homepage = "https://github.com/wlrfx/scenefx";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    mainProgram = "scenefx";
+    pkgConfigModules = [ "scenefx" ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3f6706db97cf..4b49b8e6a1f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6677,6 +6677,13 @@ with pkgs;
   SDL = sdl12-compat;
   SDL2 = sdl2-compat;
 
+  inherit
+    ({
+      scenefx_0_4 = callPackage ../by-name/sc/scenefx/0_4.nix { };
+    })
+    scenefx_0_4
+    ;
+
   sev-snp-measure = with python3Packages; toPythonApplication sev-snp-measure;
 
   graphite2 = callPackage ../development/libraries/silgraphite/graphite2.nix { };
