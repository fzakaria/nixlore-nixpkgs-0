From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] partydeck: init at 0.8.6
Date: Wed, 20 May 2026 19:46:03 +0000
Message-ID: <522351.patch.38fb863dc759@nixpkgs.nixlore.dev>
In-Reply-To: <522351@nixpkgs.nixlore.dev>
References: <522351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522351/commits/38fb863dc75982308a31e9cd9d066ec294717507
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/partydeck/package.nix | 99 +++++++++++++++++++++++++++
 1 file changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/pa/partydeck/package.nix

diff --git a/pkgs/by-name/pa/partydeck/package.nix b/pkgs/by-name/pa/partydeck/package.nix
new file mode 100644
index 000000000000..81c3dfbb819b
--- /dev/null
+++ b/pkgs/by-name/pa/partydeck/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  pkg-config,
+
+  bubblewrap,
+  fontconfig,
+  fuse-overlayfs,
+  gamescope-kbm,
+  libGL,
+  libx11,
+  libxcursor,
+  libxi,
+  libxkbcommon,
+  libxrandr,
+  openssl,
+  umu-launcher,
+  util-linux,
+  wayland,
+  xdg-utils,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "partydeck";
+  version = "0.8.6";
+
+  src = fetchFromGitHub {
+    owner = "partydeck";
+    repo = "partydeck";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BLgaQxmnLaKWo/RFOCpdjwfoYnyHXxoJy1ImJU/8ceI=";
+  };
+
+  cargoHash = "sha256-pPbMKyp3e3umhVwZ7Aj3T9RUPPTdZlGYgWUjUdy2YB8=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    fontconfig
+    libGL
+    libx11
+    libxcursor
+    libxi
+    libxkbcommon
+    libxrandr
+    openssl
+    wayland
+  ];
+
+  runtimePath = [
+    bubblewrap
+    fuse-overlayfs
+    gamescope-kbm
+    umu-launcher
+    util-linux
+    xdg-utils
+  ];
+
+  prePatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail 'version = "0.8.5"' 'version = "${finalAttrs.version}"'
+  '';
+
+  postPatch = ''
+    substituteInPlace src/paths.rs \
+      --replace-fail 'PathBuf::from("/usr/share/partydeck")' \
+                     'PathBuf::from("${placeholder "out"}/share/partydeck")'
+  '';
+
+  postInstall = ''
+    install -Dm644 res/*.js -t $out/share/partydeck
+    install -Dm644 res/*.png -t $out/share/partydeck
+    install -Dm755 res/GamingModeLauncher.sh -t $out/share/partydeck
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram $out/bin/partydeck \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}:/run/opengl-driver/lib" \
+      --prefix PATH : "${lib.makeBinPath finalAttrs.runtimePath}"
+  '';
+
+  meta = {
+    description = "Split-screen game launcher for Linux and SteamOS";
+    homepage = "https://github.com/partydeck/partydeck";
+    changelog = "https://github.com/partydeck/partydeck/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "partydeck";
+    maintainers = [ lib.maintainers.imalison ];
+    platforms = lib.platforms.linux;
+  };
+})
