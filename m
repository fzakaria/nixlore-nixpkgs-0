From: "Jess" <jess@jessie.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angle: mirror libglvnd library names
Date: Thu, 04 Sep 2025 05:02:37 +0000
Message-ID: <440054.patch.a355fa78f3ad@nixpkgs.nixlore.dev>
In-Reply-To: <440054@nixpkgs.nixlore.dev>
References: <440054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440054/commits/a355fa78f3ad75e5adaa0be5b0ffc0f70cb7535b
X-GitHub-Login: ttrssreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/angle/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
index aa26d67bd2e9..ce0ddde4530e 100644
--- a/pkgs/by-name/an/angle/package.nix
+++ b/pkgs/by-name/an/angle/package.nix
@@ -20,6 +20,7 @@ let
   llvmPackages = llvmPackages_21;
   llvmMajorVersion = lib.versions.major llvmPackages.llvm.version;
   arch = stdenv.hostPlatform.parsed.cpu.name;
+  shlExt = toString (builtins.splitVersion stdenv.hostPlatform.extensions.sharedLibrary);
   triplet = lib.getAttr arch {
     "x86_64" = "x86_64-unknown-linux-gnu";
     "aarch64" = "aarch64-unknown-linux-gnu";
@@ -95,6 +96,8 @@ stdenv.mkDerivation (finalAttrs: {
     # On darwin during linking:
     # clang++: error: argument unused during compilation: '-stdlib=libc++'
     "treat_warnings_as_errors=false"
+    "angle_egl_extension=\"${shlExt}.1.1.0\""
+    "angle_glesv2_extension=\"${shlExt}.2.1.0\""
   ];
 
   patches = [
@@ -131,9 +134,25 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstallPhase
 
+    symlink() {
+      local -r name=$1
+      local -r baseName=$2
+      local -r major=$3
+
+      ln -vs "$out/lib/$name" "$out/lib/$baseName.${shlExt}.$major"
+      ln -vs "$out/lib/$name" "$out/lib/$baseName.${shlExt}"
+    }
+
     install -v -m755 -D \
       *${stdenv.hostPlatform.extensions.sharedLibrary}* \
       -t "$out/lib"
+
+    symlink "libEGL.${shlExt}.1.1.0" "libEGL" "1"
+    symlink "libEGL_vulkan_secondaries.${shlExt}.1.1.0" "libEGL_vulkan_secondaries" "1"
+    symlink "libGLESv2.${shlExt}.2.1.0" "libGLESv2" "2"
+    symlink "libGLESv2_vulkan_secondaries.${shlExt}.2.1.0" "libGLESv2_vulkan_secondaries" "2"
+    symlink "libGLESv2_with_capture.${shlExt}.2.1.0" "libGLESv2_with_capture" "2"
+
     install -v -m755 -D \
       angle_shader_translator \
       gaussian_distribution_gentables \
