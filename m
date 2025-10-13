From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] onscripter: init at 20230825
Date: Mon, 13 Oct 2025 00:43:04 +0000
Message-ID: <451514.patch.c49d51b8232e@nixpkgs.nixlore.dev>
In-Reply-To: <451514@nixpkgs.nixlore.dev>
References: <451514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451514/commits/c49d51b8232e9b0c1384ad3a6c2c636a06bf643b
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../on/onscripter/add-make-install.patch      | 12 +++
 .../on/onscripter/fix-darwin-build.patch      | 23 +++++
 .../on/onscripter/fix-linux-build.patch       | 23 +++++
 pkgs/by-name/on/onscripter/package.nix        | 97 +++++++++++++++++++
 4 files changed, 155 insertions(+)
 create mode 100644 pkgs/by-name/on/onscripter/add-make-install.patch
 create mode 100644 pkgs/by-name/on/onscripter/fix-darwin-build.patch
 create mode 100644 pkgs/by-name/on/onscripter/fix-linux-build.patch
 create mode 100644 pkgs/by-name/on/onscripter/package.nix

diff --git a/pkgs/by-name/on/onscripter/add-make-install.patch b/pkgs/by-name/on/onscripter/add-make-install.patch
new file mode 100644
index 000000000000..f383c924059e
--- /dev/null
+++ b/pkgs/by-name/on/onscripter/add-make-install.patch
@@ -0,0 +1,12 @@
+diff --git a/Makefile.onscripter b/Makefile.onscripter
+index 0522dd0..6eede0d 100644
+--- a/Makefile.onscripter
++++ b/Makefile.onscripter
+@@ -130,3 +130,7 @@ FontInfo$(OBJSUFFIX): FontInfo.h Encoding.h
+ DirtyRect$(OBJSUFFIX) : DirtyRect.h
+ AVIWrapper$(OBJSUFFIX): AVIWrapper.h
+ LUAHandler$(OBJSUFFIX): $(ONSCRIPTER_HEADER) LUAHandler.h
++
++.PHONY: install
++install:
++	install -Dm755 -t $(out)/bin $(TARGET)
diff --git a/pkgs/by-name/on/onscripter/fix-darwin-build.patch b/pkgs/by-name/on/onscripter/fix-darwin-build.patch
new file mode 100644
index 000000000000..56f4530463e1
--- /dev/null
+++ b/pkgs/by-name/on/onscripter/fix-darwin-build.patch
@@ -0,0 +1,23 @@
+diff --git a/Makefile.MacOSX b/Makefile.MacOSX
+index 878ebf9..03f83c3 100644
+--- a/Makefile.MacOSX
++++ b/Makefile.MacOSX
+@@ -6,12 +6,17 @@
+ 
+ INCS = `sdl-config --cflags` `smpeg-config --cflags`
+ 
+-LIBS = `sdl-config --libs` `smpeg-config --libs` `freetype-config --libs` -lSDL_ttf -lSDL_image -lSDL_mixer -lbz2 -lm -ljpeg -framework QuickTime -framework CoreFoundation
++LIBS = `sdl-config --libs` `smpeg-config --libs` `freetype-config --libs` -lSDL_ttf -lSDL_image -lSDL_mixer -lbz2 -lm -ljpeg
+ DEFS = -DMACOSX -DUSE_CDROM -DUTF8_CAPTION -DUTF8_FILESYSTEM
+ 
+ EXESUFFIX =
+ OBJSUFFIX = .o
+ 
++# optional: lua
++DEFS += -DUSE_LUA
++LIBS += -llua
++EXT_OBJS += LUAHandler$(OBJSUFFIX)
++
+ .SUFFIXES:
+ .SUFFIXES: $(OBJSUFFIX) .cpp .h
+ 
diff --git a/pkgs/by-name/on/onscripter/fix-linux-build.patch b/pkgs/by-name/on/onscripter/fix-linux-build.patch
new file mode 100644
index 000000000000..5348881c57f7
--- /dev/null
+++ b/pkgs/by-name/on/onscripter/fix-linux-build.patch
@@ -0,0 +1,23 @@
+diff --git a/Makefile.Linux b/Makefile.Linux
+index 2b551bd..efb1f68 100644
+--- a/Makefile.Linux
++++ b/Makefile.Linux
+@@ -41,17 +41,9 @@ LIBS += -logg -lvorbis -lvorbisfile
+ # optional: support CD audio
+ DEFS += -DUSE_CDROM
+ 
+-# optional: avifile
+-DEFS += -DUSE_AVIFILE
+-INCS += `avifile-config --cflags`
+-LIBS += `avifile-config --libs`
+-TARGET += simple_aviplay$(EXESUFFIX)
+-EXT_OBJS += AVIWrapper$(OBJSUFFIX)
+-
+ # optional: lua
+ DEFS += -DUSE_LUA
+-INCS += -I/usr/include/lua5.1
+-LIBS += -llua5.1
++LIBS += -llua
+ EXT_OBJS += LUAHandler$(OBJSUFFIX)
+ 
+ # optional: force screen width for PDA
diff --git a/pkgs/by-name/on/onscripter/package.nix b/pkgs/by-name/on/onscripter/package.nix
new file mode 100644
index 000000000000..fdf5f537ed31
--- /dev/null
+++ b/pkgs/by-name/on/onscripter/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  SDL,
+  SDL_image,
+  SDL_mixer,
+  SDL_ttf,
+  bzip2,
+  fetchFromGitHub,
+  fontconfig,
+  freetype,
+  libjpeg,
+  libogg,
+  libpng,
+  libvorbis,
+  lua5_1,
+  runCommand,
+  smpeg,
+  stdenv,
+}:
+
+let
+  inherit (stdenv.hostPlatform) isDarwin;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "onscripter";
+  version = "20230825";
+
+  src = fetchFromGitHub {
+    owner = "ogapee";
+    repo = "onscripter";
+    rev = finalAttrs.version;
+    hash = "sha256-XaZTtOkV+2dHmcgZ4GbyiMxRBYdwT5eHxx+r05eAmBw=";
+  };
+
+  patches = [
+    # Add "install" target to Makefile
+    ./add-make-install.patch
+    # 1. Remove libavifile dependency, which is old and unmaintained
+    # 2. Replace -llua5.1 with -llua because the former didn't work even with Lua 5.1
+    ./fix-linux-build.patch
+    # 1. Remove direct linker flags for macOS SDKs.
+    # 2. Build with Lua
+    #
+    # ONScripter appears to depend on macOS SDKs only indirectly through SDL, so flags provided by
+    # the sdl-config command should suffice. The existing flags also referenced the deprecated
+    # QuickTime framework, resulting in a build failure.
+    ./fix-darwin-build.patch
+  ];
+
+  nativeBuildInputs = [
+    # Take cross compilation into account
+    (
+      let
+        commands = [
+          "${lib.getDev SDL}/bin/sdl-config"
+          "${lib.getDev smpeg}/bin/smpeg-config"
+        ]
+        ++ lib.optionals isDarwin [
+          "${lib.getDev freetype}/bin/freetype-config"
+        ];
+      in
+      runCommand "onscripter-host-deps" { } ''
+        mkdir -p $out/bin
+        ln -s ${lib.escapeShellArgs commands} $out/bin
+      ''
+    )
+  ];
+
+  buildInputs = [
+    SDL
+    SDL_image
+    SDL_mixer
+    SDL_ttf
+    bzip2
+    libjpeg
+    libogg
+    libpng
+    libvorbis
+    lua5_1
+    smpeg
+  ]
+  ++ (if isDarwin then [ freetype ] else [ fontconfig ]);
+
+  # The build script for BSDs also fall under Makefile.Linux
+  makefile = if isDarwin then "Makefile.MacOSX" else "Makefile.Linux";
+
+  strictDeps = true;
+
+  meta = {
+    homepage = "https://ogapee.github.io/www/onscripter_en.html";
+    description = "Japanese visual novel scripting engine";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "onscripter";
+    maintainers = with lib.maintainers; [ midchildan ];
+    platforms = lib.platforms.unix;
+  };
+})
