From: "Your Name" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hydra-slayer: init at 18.3-unstable-2025-01-28
Date: Sat, 06 Jun 2026 07:57:16 +0000
Message-ID: <528693.patch.d0962516eed8@nixpkgs.nixlore.dev>
In-Reply-To: <528693@nixpkgs.nixlore.dev>
References: <528693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528693/commits/d0962516eed849a33b0164a433796d9ee3fa37d8
X-GitHub-Login: mikolajkniejski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydra-slayer/package.nix | 102 +++++++++++++++++++++++
 1 file changed, 102 insertions(+)
 create mode 100644 pkgs/by-name/hy/hydra-slayer/package.nix

diff --git a/pkgs/by-name/hy/hydra-slayer/package.nix b/pkgs/by-name/hy/hydra-slayer/package.nix
new file mode 100644
index 000000000000..6974cb8f7dde
--- /dev/null
+++ b/pkgs/by-name/hy/hydra-slayer/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
+  SDL2_net,
+  SDL2_ttf,
+  libGL,
+  luajit,
+  ncurses,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hydra-slayer";
+  version = "18.3-unstable-2025-01-28";
+
+  src = fetchFromGitHub {
+    owner = "zenorogue";
+    repo = "noteye";
+    rev = "55bb69d716a9fb269c6364f9df89d4bc260cb1a1";
+    hash = "sha256-QUI+5yChNJzRTcxWOJUon5ESIqg6zQs5yVPbew6AgOI=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  env.NIX_CFLAGS_COMPILE = "-I${lib.getDev SDL2}/include/SDL2";
+
+  buildInputs = [
+    SDL2
+    SDL2_image
+    SDL2_mixer
+    SDL2_net
+    SDL2_ttf
+    libGL
+    luajit
+    ncurses
+    zlib
+  ];
+
+  postPatch = ''
+    substituteInPlace src/Makefile \
+      --replace-fail ' -Werror' "" \
+      --replace-fail '-I/usr/include/lua5.1' "" \
+      --replace-fail '-lcurses' '-lncursesw' \
+      --replace-fail '/usr/share/noteye' "$out/share/noteye"
+    substituteInPlace src/hydraslayer.sh \
+      --replace-fail '/usr/share/noteye' "$out/share/noteye"
+  '';
+
+  preBuild = ''
+    cd src
+  '';
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ../noteye       $out/share/noteye/noteye
+    install -Dm755 ../libnoteye.so $out/share/noteye/libnoteye.so
+
+    mkdir -p $out/share/noteye/gfx/dawnlike
+    cp ../gfx/*.png ../gfx/*.jpeg ../gfx/*.ttf ../gfx/*.otf $out/share/noteye/gfx/
+    cp -r ../gfx/dawnlike/{Items,Objects,Characters,GUI,README.txt} \
+        $out/share/noteye/gfx/dawnlike/
+
+    mkdir -p $out/share/noteye/sound
+    cp -r ../sound/hydra-old ../sound/hydra-new $out/share/noteye/sound/
+
+    mkdir -p $out/share/noteye/{common,games}
+    install -Dm644 ../common/*.noe -t $out/share/noteye/common/
+    install -Dm644 ../games/*.noe  -t $out/share/noteye/games/
+
+    install -Dm755 hydraslayer.sh $out/bin/hydraslayer
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Puzzle roguelike about slaying multi-headed mythological hydras";
+    longDescription = ''
+      Hydra Slayer is a turn-based puzzle roguelike in which the player must
+      work out the optimal sequence of weapon attacks to slay hydras whose
+      heads regrow after each cut. It is built on top of the NotEye engine
+      (which is bundled here as the underlying runtime).
+    '';
+    homepage = "https://github.com/zenorogue/noteye";
+    license = with lib.licenses; [
+      gpl3Plus
+      cc-by-sa-30
+    ];
+    mainProgram = "hydraslayer";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      mikolajkniejski
+    ];
+  };
+})
