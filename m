From: "Mysaa Java" <mysaa@hadoly.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sm64ap: init at 0-unstable-2026-07-27
Date: Mon, 24 Aug 2026 14:01:17 +0000
Message-ID: <556081.patch.3514a2b8a9ce@nixpkgs.nixlore.dev>
In-Reply-To: <556081@nixpkgs.nixlore.dev>
References: <556081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556081/commits/3514a2b8a9ceaae899d92c2a93f8db521238f211
X-GitHub-Login: MysaaJava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/sm64ap/fix-makefile.patch |  26 +++++
 pkgs/by-name/sm/sm64ap/package.nix        | 136 ++++++++++++++++++++++
 2 files changed, 162 insertions(+)
 create mode 100644 pkgs/by-name/sm/sm64ap/fix-makefile.patch
 create mode 100644 pkgs/by-name/sm/sm64ap/package.nix

diff --git a/pkgs/by-name/sm/sm64ap/fix-makefile.patch b/pkgs/by-name/sm/sm64ap/fix-makefile.patch
new file mode 100644
index 000000000000..cc7e15979bde
--- /dev/null
+++ b/pkgs/by-name/sm/sm64ap/fix-makefile.patch
@@ -0,0 +1,26 @@
+diff --git a/Makefile b/Makefile
+index fe65e47..b26b770 100644
+--- a/Makefile
++++ b/Makefile
+@@ -1038,12 +1038,18 @@ ifeq ($(GCC_MAJORVERSION_BELOW15),1)
+   CMAKE_CFLAGS:=""
+ endif
+ 
++ifeq ($(DISCORDRPC),1)
++	LDFLAGS += -L$(DISCORDRPC_LD_PATH) -ldiscord-rpc
++endif
++LDFLAGS += -L$(APCPP_LD_PATH) -lAPCpp
++LDFLAGS += $(shell pkg-config --libs sdl2 ixwebsocket zlib)
++
++
+ $(APCPP_LIB): lib/APCpp/Archipelago.cpp lib/APCpp/Archipelago.h
+ 	cd lib/APCpp && mkdir -p build && cd build && CXX=$(CXX) cmake .. $(CMAKE_WIN_BUILD_FLAG) -DMBEDTLS_FATAL_WARNINGS=OFF -DCMAKE_C_FLAGS=$(CMAKE_CFLAGS) && CXX=$(CXX) cmake --build .
+ 
+-$(EXE): $(O_FILES) $(MIO0_FILES:.mio0=.o) $(SOUND_OBJ_FILES) $(ULTRA_O_FILES) $(GODDARD_O_FILES) $(if $(RPC_LIBS),$(BUILD_DIR)/$(RPC_LIBS),) $(APCPP_LIB)
+-	$(LD) $(LDFLAGS_STATIC) -L $(BUILD_DIR) -o $@ $(O_FILES) $(SOUND_OBJ_FILES) $(ULTRA_O_FILES) $(GODDARD_O_FILES) $(LDFLAGS) $(APCPP_LIB) -Wl,-rpath,.
+-	cp $(APCPP_LIB) $(BUILD_DIR)
++$(EXE): $(O_FILES) $(MIO0_FILES:.mio0=.o) $(SOUND_OBJ_FILES) $(ULTRA_O_FILES) $(GODDARD_O_FILES)
++	$(LD) $(LDFLAGS_STATIC) -L $(BUILD_DIR) -o $@ $(O_FILES) $(SOUND_OBJ_FILES) $(ULTRA_O_FILES) $(GODDARD_O_FILES) $(LDFLAGS) -Wl,-rpath,.
+ 
+ .PHONY: all clean distclean default diff test load libultra res
+ .PRECIOUS: $(BUILD_DIR)/bin/%.elf $(SOUND_BIN_DIR)/%.ctl $(SOUND_BIN_DIR)/%.tbl $(SOUND_SAMPLE_TABLES) $(SOUND_BIN_DIR)/%.s $(BUILD_DIR)/%
diff --git a/pkgs/by-name/sm/sm64ap/package.nix b/pkgs/by-name/sm/sm64ap/package.nix
new file mode 100644
index 000000000000..44e65dee4e04
--- /dev/null
+++ b/pkgs/by-name/sm/sm64ap/package.nix
@@ -0,0 +1,136 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  python3,
+  pkg-config,
+  audiofile,
+  SDL2,
+  libGL,
+  openssl,
+  hexdump,
+  cmake,
+  apcpp,
+  zlib,
+  ixwebsocket,
+  sm64baserom,
+  discord-rpc,
+  region ? "us",
+  _60fps ? true,
+  extended-moveset ? false,
+  nonstop ? false,
+  bettercamera ? true,
+  with-discord-rpc ? true,
+  fix-textures ? true,
+  no-drawing-distance ? true,
+}:
+let
+  baseRom = (sm64baserom.override { inherit region; }).romPath;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sm64ap";
+  version = "0-unstable-2026-07-27";
+
+  src = fetchFromGitHub {
+    owner = "N00byKing";
+    repo = "sm64ex";
+    rev = "d73bce2e046a87d3ce1e4ae5fb1979fb290cc684";
+    hash = "sha256-wCUfHSSGDn40/NGl1FuBBlqNVPn1HLSkx/VEIi/bna8=";
+  };
+
+  patches = [
+    ./fix-makefile.patch
+  ]
+  ++ lib.optionals _60fps [
+    (fetchpatch {
+      name = "60fps_ex.patch";
+      url = "file://${finalAttrs.src}/enhancements/60fps_ex.patch";
+      hash = "sha256-2V7WcZ8zG8Ef0bHmXVz2iaR48XRRDjTvynC4RPxMkcA=";
+    })
+  ]
+  ++ lib.optionals extended-moveset [
+    (fetchpatch {
+      name = "Extended.Moveset.v1.03b.sm64ex_archipelago.patch";
+      url = "file://${finalAttrs.src}/enhancements/Extended.Moveset.v1.03b.sm64ex_archipelago.patch";
+      hash = "sha256-kvsVZu5sXRJpya2BcnJOA+sgORBL3jK6YiZf/Gt3LlA=";
+    })
+  ]
+  ++ lib.optionals nonstop [
+    (fetchpatch {
+      name = "nonstop_mode_always_enabled.patch";
+      url = "file://${finalAttrs.src}/enhancements/nonstop_mode_always_enabled.patch";
+      hash = "sha256-s9V8UeIcjNyczfNPmgawgCmKJUkdCItSEr1cQ3ZyX/Q=";
+    })
+  ];
+
+  dontConfigure = true;
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    python3
+    pkg-config
+    hexdump
+    cmake
+  ];
+
+  buildInputs = [
+    apcpp
+    ixwebsocket
+    zlib
+    audiofile
+    SDL2
+    libGL
+    openssl
+  ]
+  ++ lib.optionals with-discord-rpc [ discord-rpc ];
+
+  makeFlags = [
+    "VERSION=${region}"
+  ]
+  ++ lib.optionals bettercamera [ "BETTERCAMERA=1" ]
+  ++ lib.optionals no-drawing-distance [ "NODRAWINGDISTANCE=1" ]
+  ++ lib.optionals fix-textures [ "TEXTURE_FIX=1" ]
+  ++ lib.optionals with-discord-rpc [ "DISCORDRPC=1" ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "OSX_BUILD=1" ];
+
+  env = {
+    DISCORDRPC_LD_PATH = "${discord-rpc}/lib";
+    APCPP_LD_PATH = "${apcpp}/lib";
+  };
+
+  # We remove dependency of the git-submodule apcpp
+  postPatch = ''
+    patchShebangs extract_assets.py
+  '';
+
+  preBuild = ''
+    ln -s ${baseRom} ./baserom.${region}.z64
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp build/${region}_pc/sm64.${region}.f3dex2e $out/bin/sm64ex
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/N00byKing/sm64ex/tree/archipelago";
+    description = "Fork of sm64ex adding a link to archipelago";
+    longDescription = ''
+      Note that you must supply a baserom yourself from which to extract assets.
+      If you are not using a US baserom, you must overwrite the "region" attribute with either "eu" or "jp".
+    '';
+    mainProgram = "sm64ex";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      mysaa
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
