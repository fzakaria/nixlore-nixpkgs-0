From: "ShevRuslan1" <ShevRuslan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] refract: init at 1.3.4
Date: Wed, 19 Aug 2026 20:03:48 +0000
Message-ID: <554448.patch.cb92a28b6d45@nixpkgs.nixlore.dev>
In-Reply-To: <554448@nixpkgs.nixlore.dev>
References: <554448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554448/commits/cb92a28b6d4550153eda0fe1fbb5fcfbc1a48011
X-GitHub-Login: ShevRuslan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/refract/package.nix | 89 +++++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100755 pkgs/by-name/re/refract/package.nix

diff --git a/pkgs/by-name/re/refract/package.nix b/pkgs/by-name/re/refract/package.nix
new file mode 100755
index 000000000000..ac4f22ec3122
--- /dev/null
+++ b/pkgs/by-name/re/refract/package.nix
@@ -0,0 +1,89 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, rustPlatform
+, cargo-tauri
+, fetchPnpmDeps
+, nodejs_24
+, pnpm_11
+, pnpmConfigHook
+, pkg-config
+, wrapGAppsHook4
+, glib-networking
+, libayatana-appindicator
+, webkitgtk_4_1
+, addDriverRunpath
+, alsa-lib
+, flite
+, fontconfig
+, jdk8
+, jdk17
+, jdk21
+, jdk25
+, libGL
+, libjack2
+, libpulseaudio
+, libx11
+, libxcursor
+, libxext
+, libxrandr
+, libxxf86vm
+, pipewire
+, udev
+, xdg-utils
+, xrandr
+}:
+
+let
+  version = "1.3.4";
+  src = fetchFromGitHub {
+    owner = "RefractMC";
+    repo = "Refract_MC";
+    rev = "v${version}";
+    hash = "sha256-RpJL0sBAhrifYPHJP6jJwh4uwqWhyzJAjsmEEQnP9ag=";
+  };
+  runtimeLibraries = [
+    addDriverRunpath.driverLink libGL libx11 libxcursor libxext libxrandr
+    libxxf86vm stdenv.cc.cc alsa-lib flite libjack2 libpulseaudio pipewire udev
+  ];
+in
+rustPlatform.buildRustPackage {
+  pname = "refract";
+  inherit version src;
+  cargoRoot = "apps/tauri/src-tauri";
+  buildAndTestSubdir = "apps/tauri/src-tauri";
+  cargoLock.lockFile = "${src}/apps/tauri/src-tauri/Cargo.lock";
+
+  pnpmDeps = fetchPnpmDeps {
+    pname = "refract";
+    inherit version src;
+    pnpm = pnpm_11;
+    fetcherVersion = 4;
+    hash = "sha256-12RZzs30Ao+JTvyF5Af0oVOEeD/PvSUZKLSbRgcsiXs=";
+  };
+
+  nativeBuildInputs = [ cargo-tauri.hook nodejs_24 pkg-config pnpmConfigHook pnpm_11 wrapGAppsHook4 ];
+  buildInputs = [ glib-networking libayatana-appindicator webkitgtk_4_1 ];
+
+  env.REFRACT_UPDATER_ENABLED = "false";
+  postPatch = ''
+    substituteInPlace apps/tauri/src-tauri/tauri.conf.json \
+      --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false'
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : ${lib.makeBinPath [ jdk8 jdk17 jdk21 jdk25 fontconfig xdg-utils xrandr ]}
+      --set LD_LIBRARY_PATH ${lib.makeLibraryPath runtimeLibraries}
+    )
+  '';
+
+  meta = {
+    description = "Fast, open-source Minecraft launcher built with Tauri and React";
+    homepage = "https://refractmc.net";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "refract-tauri";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ShevRuslan1];
+  };
+}
