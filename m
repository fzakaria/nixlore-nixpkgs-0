From: "Wolfgang Jeltsch" <wolfgang@jeltsch.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freeciv21: init at 3.2-dev.4
Date: Thu, 16 Jul 2026 22:27:25 +0000
Message-ID: <542738.patch.65ceab9b7499@nixpkgs.nixlore.dev>
In-Reply-To: <542738@nixpkgs.nixlore.dev>
References: <542738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542738/commits/65ceab9b7499ee34608e442dea3bc4afae8188e5
X-GitHub-Login: jeltsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freeciv21/package.nix | 86 +++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/fr/freeciv21/package.nix

diff --git a/pkgs/by-name/fr/freeciv21/package.nix b/pkgs/by-name/fr/freeciv21/package.nix
new file mode 100644
index 000000000000..5096f94d4078
--- /dev/null
+++ b/pkgs/by-name/fr/freeciv21/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  gettext,
+  readline,
+  python3,
+  lua5_3,
+  sqlite,
+  SDL2_mixer,
+  libertinus,
+  qt6,
+  kdePackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "freeciv21";
+  version = "3.2-dev.4";
+  src = fetchFromGitHub {
+    owner = "longturn";
+    repo = "freeciv21";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6E6yW7boXotEPNm2VTtthqmGFl3taX/XA5OpL1+/3ZY=";
+  };
+  strictDeps = true;
+  __structuredAttrs = true;
+  nativeBuildInputs = [
+    cmake
+    ninja
+    python3
+    qt6.wrapQtAppsHook
+  ];
+  buildInputs = [
+    gettext
+    readline
+    lua5_3
+    sqlite
+    SDL2_mixer
+    libertinus
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qtmultimedia
+    kdePackages.karchive
+  ];
+  configurePhase = ''
+    runHook preConfigure
+    cmake -B build -G Ninja \
+      -DCMAKE_BUILD_TYPE=Release \
+      -DFREECIV_DOWNLOAD_FONTS=0 \
+      -DCMAKE_INSTALL_PREFIX=$out
+    runHook postConfigure
+  '';
+  buildPhase = ''
+    runHook preBuild
+    cmake --build build
+    runHook postBuild
+  '';
+  installPhase = ''
+    runHook preInstall
+    cmake --install build
+    ln -s ${libertinus}/share/fonts $out/share
+    runHook postInstall
+  '';
+  meta = {
+    description = "Empire-building strategy game";
+    longDescription = ''
+      Freeciv21 is a turn-based, empire-building strategy game in which
+      each player becomes the leader of a civilization. You build
+      cities, develop infrastructure, wage wars, and more, thereby
+      competing or collaborating with leaders of other nations. The game
+      begins at the dawn of history and stretches into the space age.
+
+      Freeciv21 is rooted in the well-known game Freeciv and extends it
+      for more fun, with a revived focus on competitive multiplayer
+      environments. Players can choose from over 500 nations and can
+      play against the computer or against other people in an active
+      online community.
+    '';
+    homepage = "https://github.com/longturn/freeciv21";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ jeltsch ];
+    mainProgram = "freeciv21-client";
+  };
+})
