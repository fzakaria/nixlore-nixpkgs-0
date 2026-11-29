From: "Simon" <simongvanderweij@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nightcap: init at 0.6.0
Date: Sun, 29 Nov 2026 13:29:13 +0000
Message-ID: <595036.patch.d743a7d015ac@nixpkgs.nixlore.dev>
In-Reply-To: <595036@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036/commits/d743a7d015ac9a014502dd6608daec65393f37ab
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nightcap/package.nix | 118 +++++++++++++++++++++++++++
 1 file changed, 118 insertions(+)
 create mode 100644 pkgs/by-name/ni/nightcap/package.nix

diff --git a/pkgs/by-name/ni/nightcap/package.nix b/pkgs/by-name/ni/nightcap/package.nix
new file mode 100644
index 000000000000..cc40083ffea1
--- /dev/null
+++ b/pkgs/by-name/ni/nightcap/package.nix
@@ -0,0 +1,118 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  lld,
+  ninja,
+  pkg-config,
+  makeBinaryWrapper,
+  capstone,
+  curl,
+  fontconfig,
+  gamemode,
+  glib,
+  glib-networking,
+  gtk4,
+  hicolor-icon-theme,
+  libadwaita,
+  elfutils,
+  ffmpeg,
+  libglvnd,
+  libplacebo,
+  libpng,
+  libsecret,
+  libsoup_3,
+  utf8proc,
+  libyaml,
+  minizip,
+  nlohmann_json,
+  openssl,
+  sdl3,
+  sdl3-ttf,
+  webkitgtk_6_0,
+  zlib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nightcap";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "CoderDayton";
+    repo = "nightcap";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-NPxKmj1cfuO6cc26ElTClMRG1WDQtJFNnXcbz3NAeNA=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    lld
+    ninja
+    pkg-config
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    capstone
+    curl
+    fontconfig
+    # Loaded with dlmopen at runtime. Keeping it here also adds libgamemode.so.0
+    # to the wrapped binaries.
+    gamemode
+    glib
+    glib-networking
+    gtk4
+    hicolor-icon-theme
+    libadwaita
+    elfutils
+    ffmpeg
+    libglvnd
+    libplacebo
+    libpng
+    libsecret
+    libsoup_3
+    utf8proc
+    libyaml
+    minizip
+    nlohmann_json
+    openssl
+    sdl3
+    sdl3-ttf
+    webkitgtk_6_0
+    zlib
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_LIBDIR=libexec"
+    "-DMOCKTAIL_DEFAULT_COMPATIBILITY_MANIFEST=${placeholder "out"}/share/mocktail/metadata/roblox_compatibility.json"
+    "-DMOCKTAIL_DEFAULT_SIGNING_TRUST_MANIFEST=${placeholder "out"}/share/mocktail/metadata/roblox_signing_certificates.json"
+    "-DMOCKTAIL_DEFAULT_DOWNLOAD_SOURCES_MANIFEST=${placeholder "out"}/share/mocktail/metadata/roblox_download_sources.json"
+    "-DBUILD_TESTING=OFF"
+  ];
+
+  postInstall = ''
+    rm $out/bin/mocktail
+    makeWrapper $out/libexec/mocktail/mocktail $out/bin/mocktail \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs} \
+      --prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules"
+
+    ln -s $out/bin/mocktail $out/bin/nightcap
+  '';
+
+  meta = {
+    description = "Android x86-64 Roblox compatibility runtime for Linux";
+    homepage = "https://github.com/CoderDayton/nightcap";
+    changelog = "https://github.com/CoderDayton/nightcap/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      inomish
+      coderdayton
+    ];
+    mainProgram = "mocktail";
+  };
+})
