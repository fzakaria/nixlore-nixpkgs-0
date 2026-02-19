From: "leha44581" <leha55481@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] KSA: init at 2026.5.7.4397
Date: Thu, 19 Feb 2026 20:52:09 +0000
Message-ID: <492242.patch.670a36178e0a@nixpkgs.nixlore.dev>
In-Reply-To: <492242@nixpkgs.nixlore.dev>
References: <492242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492242/commits/670a36178e0aac8fc085f133ae6470f47c021686
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ks/ksa/package.nix | 99 +++++++++++++++++++++++++++++++++
 1 file changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/ks/ksa/package.nix

diff --git a/pkgs/by-name/ks/ksa/package.nix b/pkgs/by-name/ks/ksa/package.nix
new file mode 100644
index 000000000000..6093f6afab50
--- /dev/null
+++ b/pkgs/by-name/ks/ksa/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  callPackage,
+  makeBinaryWrapper,
+  autoPatchelfHook,
+  gcc,
+  libgcc,
+  icu,
+  libx11,
+  libxcursor,
+  libxinerama,
+  libxi,
+  libxrandr,
+  libGL,
+  libglvnd,
+  libxkbcommon,
+  wayland,
+  alsa-lib,
+  vulkan-loader,
+  vulkan-validation-layers,
+  libpulseaudio,
+  dotnet-runtime_10,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  version = "2026.5.7.4397"; # Bump to update
+  pname = "ksa";
+  src = fetchurl {
+    url = "https://ksa-linux.ahwoo.com/download?file=setup_ksa_v${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-wruBBkxmri0nJdF9lFW/aWWZfmvLft68r1CjnyaovJ0=";
+  };
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    libgcc
+    icu
+    wayland
+    libx11
+    libxcursor
+    libxinerama
+    libxi
+    libxrandr
+    libGL
+    libglvnd
+    libxkbcommon
+    alsa-lib
+    vulkan-loader
+    vulkan-validation-layers
+    libpulseaudio
+    dotnet-runtime_10
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/ksa
+    cp -a * $out/share/ksa
+    chmod +x $out/share/ksa/KSA
+    chmod +x $out/share/ksa/Brutal.Monitor.Subprocess
+
+    makeBinaryWrapper "$out/share/ksa/KSA" "$out/bin/KSA" \
+      --unset WAYLAND_DISPLAY \
+      --unset WAYLAND_SOCKET \
+      --set XDG_SESSION_TYPE "x11" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
+      --prefix VK_LAYER_PATH : "${vulkan-validation-layers}/share/vulkan/explicit_layer.d" \
+      --prefix PATH : "${dotnet-runtime_10}" \
+      --set DOTNET_ROOT "${dotnet-runtime_10}/share/dotnet" \
+      --set DOTNET_ROOT_X64 "${dotnet-runtime_10}/share/dotnet" \
+      --chdir $out/share/ksa
+
+    runHook postInstall
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://ksa.ahwoo.com";
+    description = "Mission to create the spaceflight game that inspires the next generation of space explorers";
+    #changelog = ""; # Space intentionally left blank, at the moment of writing, changelogs are only published in the game's discord
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "KSA";
+    maintainers = with lib.maintainers; [
+      leha44581
+      maevii
+    ];
+  };
+})
