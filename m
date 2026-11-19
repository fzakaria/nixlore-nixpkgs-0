From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xemu: 0.8.136 -> 0.8.139
Date: Thu, 19 Nov 2026 13:14:29 +0000
Message-ID: <590464.patch.ed3b6c44ac13@nixpkgs.nixlore.dev>
In-Reply-To: <590464@nixpkgs.nixlore.dev>
References: <590464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590464/commits/ed3b6c44ac13e90a5a27bee2ba6fd97dc3a4b578
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/xe/xemu/dsp56300.nix | 70 +++++++++++++++++++++++++++++++
 pkgs/by-name/xe/xemu/package.nix  | 13 ++++--
 2 files changed, 80 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/xe/xemu/dsp56300.nix

diff --git a/pkgs/by-name/xe/xemu/dsp56300.nix b/pkgs/by-name/xe/xemu/dsp56300.nix
new file mode 100644
index 000000000000..92134e1030e0
--- /dev/null
+++ b/pkgs/by-name/xe/xemu/dsp56300.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  testers,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dsp56300";
+  # No updateScript: xemu pins a specific version of this library (subprojects/dsp56300),
+  # so update it together with xemu.
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "xemu-project";
+    repo = "dsp56300";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-a2j9kle2VMdSxDtTcfD3MmYtk0ZHgifJcrVNu7XNtMw=";
+  };
+
+  cargoHash = "sha256-d69CVAWP8oApgqYFnAFp9lehU4Eo0TrsSyaXOVii7UE=";
+
+  __structuredAttrs = true;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  # Upstream ships no pkg-config file; xemu looks the library up as dsp56300-emu-ffi
+  postInstall = ''
+    install -Dm644 crates/emu-ffi/include/dsp56300.h -t $dev/include
+    install -Dm644 $out/lib/libdsp56300_emu_ffi.a -t $dev/lib
+    rm -r $out/lib
+
+    mkdir -p $dev/lib/pkgconfig
+    cat > $dev/lib/pkgconfig/dsp56300-emu-ffi.pc <<EOF
+    prefix=$dev
+    libdir=\''${prefix}/lib
+    includedir=\''${prefix}/include
+
+    Name: dsp56300-emu-ffi
+    Description: C FFI bindings for the DSP56300 emulator
+    Version: ${finalAttrs.version}
+    Libs: -L\''${libdir} -ldsp56300_emu_ffi
+    Libs.private: ${
+      if stdenv.hostPlatform.isDarwin then "-lpthread -lm -framework Security" else "-lpthread -ldl -lm"
+    }
+    Cflags: -I\''${includedir}
+    EOF
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  meta = {
+    description = "Motorola DSP56300 assembler, disassembler and JIT emulator";
+    homepage = "https://github.com/xemu-project/dsp56300";
+    changelog = "https://github.com/xemu-project/dsp56300/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ iedame ];
+    mainProgram = "dsp56300-emu";
+    pkgConfigModules = [ "dsp56300-emu-ffi" ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/xe/xemu/package.nix b/pkgs/by-name/xe/xemu/package.nix
index f96b323a728d..03c61bf14337 100644
--- a/pkgs/by-name/xe/xemu/package.nix
+++ b/pkgs/by-name/xe/xemu/package.nix
@@ -30,19 +30,23 @@
   cacert,
   darwin,
   desktopToDarwinBundle,
+  callPackage,
   xxhash,
   tomlplusplus,
 }:
 
+let
+  dsp56300 = callPackage ./dsp56300.nix { };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xemu";
-  version = "0.8.136";
+  version = "0.8.139";
 
   src = fetchFromGitHub {
     owner = "xemu-project";
     repo = "xemu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eZRv3GImEkT/zM0m8gnLF8hhPSbbUA5yPR7lr+fzHOI=";
+    hash = "sha256-/oOUjR7Yc6JkTW4Mia49g1jjOtaku/s0fS/cG8wvZws=";
 
     nativeBuildInputs = [
       git
@@ -55,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       meson subprojects download \
         SPIRV-Reflect VulkanMemoryAllocator berkeley-softfloat-3 berkeley-testfloat-3 genconfig glslang imgui \
-        implot json keycodemapdb nv2a_vsh_cpu volk || true
+        implot keycodemapdb nlohmann_json nv2a_vsh_cpu volk || true
       find subprojects -type d -name .git -prune -execdir rm -r {} +
     '';
   };
@@ -86,6 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk3
     curl
+    dsp56300
     libepoxy
     libpcap
     libsamplerate
@@ -170,6 +175,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru = { inherit dsp56300; };
+
   meta = {
     homepage = "https://xemu.app/";
     description = "Original Xbox emulator";
