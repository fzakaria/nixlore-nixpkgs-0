From: "AlexSutila" <alexsutila2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro: add irogb core
Date: Fri, 02 Oct 2026 01:40:31 +0000
Message-ID: <569259.patch.59e72c044ec7@nixpkgs.nixlore.dev>
In-Reply-To: <569259@nixpkgs.nixlore.dev>
References: <569259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569259/commits/59e72c044ec709c4ea36b22a4ac2446868816b23
X-GitHub-Login: AlexSutila
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libretroPackages/cores/irogb.nix       | 39 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/irogb.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/irogb.nix b/pkgs/by-name/li/libretroPackages/cores/irogb.nix
new file mode 100644
index 000000000000..dd2ec4d2c657
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/irogb.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "irogb";
+  version = "0-unstable-2026-10-01";
+
+  src = fetchFromGitHub {
+    owner = "alexsutila";
+    repo = "irogb";
+    rev = "7b6bb9b1f9cbf04e49eea0dc89c54635c2b54056";
+    hash = "sha256-mzWWGRc/NSHTX09GXUvwCJw0oKBXWS40E65KzkgXf5c=";
+  };
+
+  # Top level makefile invokes `cmake` for each build target
+  extraNativeBuildInputs = [ cmake ];
+
+  cmakeFlags = with lib.strings; [
+    (cmakeBool "BUILD_LIBRETRO" true)
+    (cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+  ];
+
+  # `mkLibretroCore` defaults to `Makefile.libretro`, but this project uses
+  # a regular `Makefile` at the top level
+  makefile = "Makefile";
+
+  # The `libretro` target is generated in its own separate CMake binary dir
+  # while `mkLibretroCore` expects it at the current working dir
+  postBuild = "cd src/frontend/libretro";
+
+  meta = {
+    description = "Libretro port of the IroGB Game Boy Color emulator";
+    homepage = "https://kaze.moe/TismForge/IroGB";
+    license = lib.licenses.gpl3Only;
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 0a8296d5d411..06bef43fe701 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -94,6 +94,8 @@ lib.makeScope newScope (self: {
 
   hatari = self.callPackage ./cores/hatari.nix { };
 
+  irogb = self.callPackage ./cores/irogb.nix { };
+
   jaxe = self.callPackage ./cores/jaxe.nix { };
 
   mame = self.callPackage ./cores/mame.nix { };
