From: "Indi" <indiesneault@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pandoralauncher: init at 2.7.3
Date: Tue, 13 Jan 2026 20:56:00 +0000
Message-ID: <479811.patch.f10f92c23b2c@nixpkgs.nixlore.dev>
In-Reply-To: <479811@nixpkgs.nixlore.dev>
References: <479811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479811/commits/f10f92c23b2c933a8652407d2cd8cf47d9061cab
X-GitHub-Login: Ind-E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandoralauncher/package.nix | 105 ++++++++++++++++++++
 1 file changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/pa/pandoralauncher/package.nix

diff --git a/pkgs/by-name/pa/pandoralauncher/package.nix b/pkgs/by-name/pa/pandoralauncher/package.nix
new file mode 100644
index 000000000000..b3ffd66c922f
--- /dev/null
+++ b/pkgs/by-name/pa/pandoralauncher/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  symlinkJoin,
+  pandoralauncher-unwrapped,
+  wayland,
+  vulkan-loader,
+  glfw3-minecraft,
+  openal,
+  libGL,
+  libX11,
+  libXcursor,
+  libXext,
+  libXrandr,
+  libXxf86vm,
+  flite,
+  alsa-lib,
+  libjack2,
+  libpulseaudio,
+  pipewire,
+  udev,
+  xrandr,
+  jdk8,
+  jdk17,
+  jdk21,
+  jdk25,
+
+  jdks ? [
+    jdk8
+    jdk17
+    jdk21
+    jdk25
+  ],
+}:
+
+symlinkJoin {
+  pname = "pandoralauncher";
+  inherit (pandoralauncher-unwrapped) version;
+
+  paths = [ pandoralauncher-unwrapped ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  postBuild =
+    let
+      runtimeLibs = [
+        wayland
+        vulkan-loader
+
+        # native
+        glfw3-minecraft
+        openal
+
+        # glfw
+        libGL
+        libX11
+        libXcursor
+        libXext
+        libXrandr
+        libXxf86vm
+
+        # lwjgl
+        (lib.getLib stdenv.cc.cc)
+
+        # narrator support
+        flite
+
+        # openal
+        alsa-lib
+        libjack2
+        libpulseaudio
+        pipewire
+
+        # oshi
+        udev
+      ];
+
+      runtimePrograms = [
+        xrandr # needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
+      ];
+    in
+    ''
+      wrapProgram $out/bin/pandora_launcher \
+      --prefix FORCE_EXTERNAL_JAVA : ${lib.makeSearchPath "bin/java" jdks} \
+      --set LD_LIBRARY_PATH ${lib.makeLibraryPath runtimeLibs} \
+      --prefix PATH : ${lib.makeBinPath runtimePrograms}
+    '';
+
+  meta = {
+    inherit (pandoralauncher-unwrapped.meta)
+      description
+      homepage
+      changelog
+      license
+      mainProgram
+      maintainers
+      platforms
+      ;
+  };
+}
