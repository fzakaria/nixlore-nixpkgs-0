From: "leha44581" <leha55481@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cubyz: init at 0.4.2
Date: Sun, 26 Oct 2025 01:23:49 +0000
Message-ID: <455683.patch.d339134533ab@nixpkgs.nixlore.dev>
In-Reply-To: <455683@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683/commits/d339134533ab2b27c177b84b1525529830426dc9
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cubyz/libs.nix    |  47 ++++++++++++
 pkgs/by-name/cu/cubyz/package.nix | 121 ++++++++++++++++++++++++++++++
 2 files changed, 168 insertions(+)
 create mode 100644 pkgs/by-name/cu/cubyz/libs.nix
 create mode 100644 pkgs/by-name/cu/cubyz/package.nix

diff --git a/pkgs/by-name/cu/cubyz/libs.nix b/pkgs/by-name/cu/cubyz/libs.nix
new file mode 100644
index 000000000000..71a2908026d4
--- /dev/null
+++ b/pkgs/by-name/cu/cubyz/libs.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  callPackage,
+  zig_0_16,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "12";
+  pname = "cubyz-libs";
+  src = fetchFromGitHub {
+    owner = "pixelguys";
+    repo = "cubyz-libs";
+    tag = finalAttrs.version;
+    hash = "sha256-ATOsUY2RWKXremtgqoNQb4FEhIXdm1h076ChiriyyUE=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  zigDeps = zig_0_16.fetchDeps {
+    inherit (finalAttrs) src pname version;
+    fetchAll = true;
+    hash = "sha256-5I3KM9yWJlE8ivVjXlVSKSrlMcBk9f09yQnCNVaml8U=";
+  };
+
+  postConfigure = ''
+    ln -s ${finalAttrs.zigDeps} $ZIG_GLOBAL_CACHE_DIR/p
+  '';
+
+  nativeBuildInputs = [
+    zig_0_16.hook
+  ];
+
+  zigBuildFlags = [
+    "-Doptimize=ReleaseSafe"
+  ];
+
+  meta = {
+    homepage = "https://github.com/PixelGuys/Cubyz-libs";
+    description = "Contains libraries used in Cubyz";
+    platforms = lib.platforms.linux;
+    mainProgram = "cubyz";
+    maintainers = with lib.maintainers; [ leha44581 ];
+  };
+})
diff --git a/pkgs/by-name/cu/cubyz/package.nix b/pkgs/by-name/cu/cubyz/package.nix
new file mode 100644
index 000000000000..7ca8e06d8e07
--- /dev/null
+++ b/pkgs/by-name/cu/cubyz/package.nix
@@ -0,0 +1,121 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  callPackage,
+  makeWrapper,
+  libx11,
+  libxcursor,
+  libGL,
+  alsa-lib,
+  vulkan-loader,
+  vulkan-validation-layers,
+  vulkan-tools,
+  makeDesktopItem,
+  copyDesktopItems,
+  zig_0_16,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "0.4.2";
+  pname = "cubyz";
+  src = fetchFromGitHub {
+    owner = "pixelguys";
+    repo = "cubyz";
+    tag = finalAttrs.version;
+    hash = "sha256-y79LSwSmtMvMyEOYMxQYQ2ApGL6NnuwuJFgWnu0ziEU=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  cubAssets = fetchFromGitHub {
+    owner = "PixelGuys";
+    repo = "Cubyz-Assets";
+    tag = "0.5.0";
+    hash = "sha256-xPCOnYyDoD4qxYTmz+mRV27yPXD2sRH2YDabhxpA1us=";
+  };
+
+  zigDeps = zig_0_16.fetchDeps {
+    inherit (finalAttrs) src pname version;
+    fetchAll = true;
+    hash = "sha256-Ggvq+hTTmFmIolz6mR7L366tSjK4aIHs13A1fnRhC90=";
+  };
+
+  postConfigure = ''
+    ln -s ${finalAttrs.zigDeps} $ZIG_GLOBAL_CACHE_DIR/p
+  '';
+
+  preBuild = "
+    mkdir -p ../Cubyz-libs/zig-out
+    ln -s ${callPackage ./libs.nix { }}/* ../Cubyz-libs/zig-out/
+  ";
+
+  nativeBuildInputs = [
+    zig_0_16.hook
+    makeWrapper # Needed for env variables
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    libx11
+    libGL
+    vulkan-loader
+    vulkan-validation-layers
+    vulkan-tools
+    libxcursor
+    alsa-lib
+  ];
+
+  zigBuildFlags = [
+    "-Doptimize=ReleaseSafe"
+  ];
+
+  postBuild = ''
+    mkdir -p $out/assets/cubyz
+    cp -r $cubAssets/* $out/assets/cubyz/.
+    cp -r $src/assets/cubyz/* $out/assets/cubyz/.
+
+    mkdir -p $out/share/icons/hicolor/256x256/apps
+    cp -r $src/assets/cubyz/logo.png $out/share/icons/hicolor/256x256/apps/cubyz.png
+
+    cat <<'EOF' > $out/launchConfig.zon
+    .{
+      .cubyzDir = "",
+      .autoEnterWorld = "",
+      .headlessServer = false,
+    }
+    EOF
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "cubyz";
+      desktopName = "Cubyz";
+      comment = finalAttrs.meta.description;
+      exec = "Cubyz";
+      icon = "cubyz";
+      categories = [ "Game" ];
+    })
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/Cubyz \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
+      --prefix VK_LAYER_PATH : "${vulkan-validation-layers}/share/vulkan/explicit_layer.d" \
+      --run "
+        cd $out/.
+      "
+  '';
+
+  meta = {
+    homepage = "https://github.com/PixelGuys/Cubyz";
+    description = "Voxel sandbox game with a large render distance, procedurally generated content and some cool graphical effects";
+    changelog = "https://github.com/PixelGuys/Cubyz/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    broken = stdenv.hostPlatform.isAarch64;
+    mainProgram = "cubyz";
+    maintainers = with lib.maintainers; [ leha44581 ];
+  };
+})
