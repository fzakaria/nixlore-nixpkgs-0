From: "HypnoticOcelot" <57046530+RealHypnoticOcelot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc3dsfs: init at 1.3.0.1
Date: Mon, 07 Dec 2026 06:15:07 +0000
Message-ID: <598623.patch.635015e3ef78@nixpkgs.nixlore.dev>
In-Reply-To: <598623@nixpkgs.nixlore.dev>
References: <598623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598623/commits/635015e3ef78314b2089f2a9915e7e9f76f9b99a
X-GitHub-Login: RealHypnoticOcelot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |   5 +
 pkgs/by-name/cc/cc3dsfs/package.nix | 138 ++++++++++++++++++++++++++++
 2 files changed, 143 insertions(+)
 create mode 100644 pkgs/by-name/cc/cc3dsfs/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 08ab82e12bda..921408a586ad 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12172,6 +12172,11 @@
     github = "hxtmdev";
     githubId = 7771007;
   };
+  hypnoticocelot = {
+    name = "HypnoticOcelot";
+    github = "RealHypnoticOcelot";
+    githubId = 57046530;
+  };
   hythera = {
     name = "Hythera";
     github = "Hythera";
diff --git a/pkgs/by-name/cc/cc3dsfs/package.nix b/pkgs/by-name/cc/cc3dsfs/package.nix
new file mode 100644
index 000000000000..80fef8ad12a5
--- /dev/null
+++ b/pkgs/by-name/cc/cc3dsfs/package.nix
@@ -0,0 +1,138 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  makeDesktopItem,
+  copyDesktopItems,
+  makeWrapper,
+  libpulseaudio,
+  cmake,
+  libgcc,
+  git,
+  libxrandr,
+  libxcursor,
+  libgudev,
+  flac,
+  libvorbis,
+  mesa-gl-headers,
+  libdrm,
+  libgbm,
+  libxft,
+  harfbuzz,
+  xorg-server,
+  libxi,
+}:
+
+let
+  # These sources can't be added from Nixpkgs, because they're used during the build process
+  # If someone wants to patch CMakeLists.txt, feel free
+  sfml-src = fetchFromGitHub {
+    owner = "SFML";
+    repo = "SFML";
+    tag = "3.1.0";
+    sha256 = "sha256-DNtOFeabU3yY1AoNS2kKZZAKdYNgPNkqG32PhY6YBDY=";
+  };
+  libusb-cmake-src = fetchFromGitHub {
+    owner = "libusb";
+    repo = "libusb-cmake";
+    tag = "v1.0.30-0";
+    sha256 = "sha256-okywuaQGmVbMu1u/9fwX1UrhiT/6maPYOB/1HypjimY=";
+  };
+  sheenbidi-src = fetchFromGitHub {
+    # Required for SFML
+    owner = "Tehreer";
+    repo = "SheenBidi";
+    tag = "v3.0.0";
+    sha256 = "sha256-e/24MlRX+93b34qD2V1+2XVhMh4WEy2qvt9Rgvybwxs=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cc3dsfs";
+  version = "1.3.0.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Lorenzooone";
+    repo = "cc3dsfs";
+    tag = finalAttrs.version;
+    hash = "sha256-9oSliq5QORrFR+OC082yAUOHUadUZIwDqHMGygaHQKQ=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    cmake
+    libgcc
+    git
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    libxrandr.dev
+    libxcursor.dev
+    libgudev.dev
+    flac.dev
+    libvorbis.dev
+    mesa-gl-headers
+    libdrm.dev
+    libgbm
+    libxft.dev
+    harfbuzz.dev
+    xorg-server.dev
+    libxi.dev
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DFETCHCONTENT_SOURCE_DIR_SFML=${sfml-src}"
+    "-DFETCHCONTENT_SOURCE_DIR_LIBUSB=${libusb-cmake-src}"
+    "-DFETCHCONTENT_SOURCE_DIR_SHEENBIDI=${sheenbidi-src}"
+  ];
+
+  configPhase = ''
+    cmake -B build
+  '';
+
+  buildPhase = ''
+    cmake --build . --config Release
+  '';
+
+  # Package with libpulseaudio, because SFML uses miniaudio (https://www.sfml-dev.org/license/#external-libraries-used-by-sfml),
+  # which has no PipeWire backend (https://miniaud.io/docs/manual/index.html#Backends), and so PipeWire environments will encounter
+  # a null audio error "Using NULL audio playback device, even though it wasn't requested"
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp bin/cc3dsfs $out/bin/cc3dsfs-unwrapped
+    makeWrapper $out/bin/cc3dsfs-unwrapped $out/bin/${finalAttrs.pname} \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libpulseaudio ]}
+
+    mkdir -p $out/lib/udev/rules.d
+    cp ../usb_rules/*.rules $out/lib/udev/rules.d/
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "cc3dsfs";
+      exec = "cc3dsfs";
+      desktopName = "cc3dsfs";
+      genericName = "Video capture software for (3)DS(i) capture cards";
+    })
+  ];
+
+  meta = {
+    description = "Video capture software for (3)DS(i) capture cards";
+    homepage = "https://github.com/Lorenzooone/cc3dsfs/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = finalAttrs.pname;
+    maintainers = with lib.maintainers; [ hypnoticocelot ];
+  };
+})
