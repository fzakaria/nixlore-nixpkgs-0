From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl-ball: init at 0-unstable-2022-10-20
Date: Wed, 20 May 2026 03:35:48 +0000
Message-ID: <522137.patch.7e7fce0cbcab@nixpkgs.nixlore.dev>
In-Reply-To: <522137@nixpkgs.nixlore.dev>
References: <522137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522137/commits/7e7fce0cbcabc136e9a76f93e9d79a090f6df013
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/sd/sdl-ball/package.nix | 103 +++++++++++++++++++++++++++
 1 file changed, 103 insertions(+)
 create mode 100644 pkgs/by-name/sd/sdl-ball/package.nix

diff --git a/pkgs/by-name/sd/sdl-ball/package.nix b/pkgs/by-name/sd/sdl-ball/package.nix
new file mode 100644
index 000000000000..9bc5871c1e87
--- /dev/null
+++ b/pkgs/by-name/sd/sdl-ball/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  desktopToDarwinBundle,
+  SDL2,
+  SDL2_mixer,
+  SDL2_ttf,
+  SDL2_image,
+  libGLU,
+  wiiuse,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sdl-ball";
+  version = "0-unstable-2022-10-20";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "DusteDdk";
+    repo = "SDL-Ball";
+    # Would use tag but it's 30 commits behind and the project isn't super up-to-date
+    rev = "437701b3e1b10618f7f05461b904d482cd1b1e59";
+    hash = "sha256-qFgE4VV4+RztVIUl/YXD81bIgyafsjyiQdkWRBjFKnA=";
+  };
+
+  nativeBuildInputs = [ SDL2 ] ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
+
+  buildInputs = [
+    SDL2
+    SDL2_mixer
+    SDL2_ttf
+    SDL2_image
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libGLU
+    # Putting wiiuse behind linux because i got weird errors, probably doable though
+    wiiuse
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'sdl-config --cflags' 'sdl2-config --cflags'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace Makefile \
+      --replace-fail '-lGL -lGLU' '-framework OpenGL'
+    substituteInPlace main.cpp display.cpp \
+      --replace-fail '<GL/gl.h>'  '<OpenGL/gl.h>'  \
+      --replace-fail '<GL/glu.h>' '<OpenGL/glu.h>'
+    substituteInPlace main.cpp \
+      --replace-fail '<GL/glext.h>' '<OpenGL/glext.h>'
+    substituteInPlace display.cpp \
+      --replace-fail 'SDL_Rect displayBounds[numOfDisplays]={0};' 'SDL_Rect displayBounds[numOfDisplays];'
+    substituteInPlace Makefile \
+      --replace-fail 'CXXFLAGS+=' 'CXXFLAGS+= -DGL_SILENCE_DEPRECATION '
+  '';
+
+  env = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    LIBS = "-lwiiuse";
+    CXXFLAGS = "-DWITH_WIIUSE";
+  };
+
+  preBuild = ''
+    makeFlagsArray+=(DATADIR="$out/share/sdl-ball/themes/")
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 sdl-ball $out/bin/sdl-ball
+
+    install -d $out/share/sdl-ball/leveleditor
+    cp -r themes $out/share/sdl-ball/
+    cp README $out/share/sdl-ball/
+    cp -r leveleditor/gfx leveleditor/index.html $out/share/sdl-ball/leveleditor/
+
+    install -Dm644 themes/default/icon32.png $out/share/pixmaps/sdl-ball.png
+    install -Dm644 sdl-ball.desktop $out/share/applications/sdl-ball.desktop
+
+    runHook postInstall
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Making the symlink and the internall app bundle the same
+    appBin=$out/Applications/SDL-Ball.app/Contents/MacOS/sdl-ball
+    rm "$appBin"
+    mv $out/bin/sdl-ball "$appBin"
+    ln -s ../Applications/SDL-Ball.app/Contents/MacOS/sdl-ball $out/bin/sdl-ball
+  '';
+
+  meta = {
+    description = "Breakout clone with pretty graphics";
+    homepage = "http://sdl-ball.sourceforge.net/";
+    changelog = "https://github.com/DusteDdk/SDL-Ball/blob/HEAD/changelog.txt";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = lib.platforms.unix;
+    mainProgram = "sdl-ball";
+  };
+})
