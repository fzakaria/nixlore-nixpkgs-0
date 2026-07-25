From: "Yearbook-enzyme" <confuser@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neon-rain: init at 0.1.0-alpha.3
Date: Sat, 25 Jul 2026 14:39:36 +0000
Message-ID: <545625.patch.ed3e19de95de@nixpkgs.nixlore.dev>
In-Reply-To: <545625@nixpkgs.nixlore.dev>
References: <545625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545625/commits/ed3e19de95deb78a027f965564ad426517d94ccc
X-GitHub-Login: Yearbook-enzyme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |   5 ++
 pkgs/by-name/ne/neon-rain/package.nix | 113 ++++++++++++++++++++++++++
 2 files changed, 118 insertions(+)
 create mode 100644 pkgs/by-name/ne/neon-rain/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e73a83bed24c..694764d62a87 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -31120,6 +31120,11 @@
     githubId = 58453832;
     keys = [ { fingerprint = "FD0A C425 9EF5 4084 F99F 9B47 2ACC 9749 7C68 FAD4"; } ];
   };
+  yearbook-enzyme = {
+    name = "Logan Campbell";
+    github = "Yearbook-enzyme";
+    githubId = 144038028;
+  };
   yechielw = {
     name = "Yechiel Worenklein";
     email = "yechielworen@gmail.com";
diff --git a/pkgs/by-name/ne/neon-rain/package.nix b/pkgs/by-name/ne/neon-rain/package.nix
new file mode 100644
index 000000000000..164d760976ae
--- /dev/null
+++ b/pkgs/by-name/ne/neon-rain/package.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeDesktopItem,
+  makeFontsConf,
+  makeWrapper,
+  pkg-config,
+  fontconfig,
+  libGL,
+  libx11,
+  libxcursor,
+  libxi,
+  libxkbcommon,
+  libxrandr,
+  migu,
+  noto-fonts-cjk-sans,
+  pipewire,
+  playerctl,
+  python3,
+  vulkan-loader,
+  wayland,
+}:
+
+let
+  fontsConf = makeFontsConf {
+    fontDirectories = [
+      migu
+      noto-fonts-cjk-sans
+    ];
+  };
+
+  desktopItem = makeDesktopItem {
+    name = "neon-rain";
+    desktopName = "Neon Rain";
+    comment = "Living, music-reactive Matrix rain";
+    exec = "neon-rain";
+    terminal = false;
+    icon = "neon-rain";
+    categories = [
+      "AudioVideo"
+      "Graphics"
+    ];
+  };
+
+  runtimeLibraries = [
+    fontconfig
+    libGL
+    libx11
+    libxcursor
+    libxi
+    libxkbcommon
+    libxrandr
+    vulkan-loader
+    wayland
+  ];
+in
+rustPlatform.buildRustPackage rec {
+  pname = "neon-rain";
+  version = "0.1.0-alpha.3";
+
+  src = fetchFromGitHub {
+    owner = "Yearbook-enzyme";
+    repo = "neon-rain";
+    rev = "v${version}";
+    hash = "sha256-ccAWXfvb44+QaT9euhO8LnJapjqTpQElWdX5Hq0EeTY=";
+  };
+
+  cargoHash = "sha256-+C3xXhmGtfqISFjZJV8Nvss4NDvGizSu7IRg9/OlEb0=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = runtimeLibraries;
+
+  postInstall = ''
+    mkdir -p \
+      "$out/share/applications" \
+      "$out/share/pixmaps" \
+      "$out/share/neon-rain"
+
+    cp -r ${desktopItem}/share/applications/* "$out/share/applications/"
+    cp docs/assets/neon-rain-social-preview.png \
+      "$out/share/pixmaps/neon-rain.png"
+    cp config/neon-rain.conf \
+      "$out/share/neon-rain/config.example.conf"
+    install -m 0755 scripts/capture-neon-rain.sh \
+      "$out/bin/neon-rain-capture"
+
+    wrapProgram "$out/bin/neon-rain" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          pipewire
+          playerctl
+          python3
+        ]
+      } \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeLibraries} \
+      --set FONTCONFIG_FILE ${fontsConf}
+  '';
+
+  meta = {
+    description = "Living, music-reactive Matrix rain visualizer";
+    homepage = "https://github.com/Yearbook-enzyme/neon-rain";
+    changelog = "https://github.com/Yearbook-enzyme/neon-rain/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.yearbook-enzyme ];
+    mainProgram = "neon-rain";
+    platforms = lib.platforms.linux;
+  };
+}
