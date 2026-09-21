From: "Noderyos" <vincent.bsod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlescope: init at 3.9.3
Date: Mon, 21 Sep 2026 08:26:47 +0000
Message-ID: <565453.patch.88eaf4245b2c@nixpkgs.nixlore.dev>
In-Reply-To: <565453@nixpkgs.nixlore.dev>
References: <565453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565453/commits/88eaf4245b2c9467099b55f69945ee0f868fc1f3
X-GitHub-Login: Noderyos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlescope/package.nix  | 74 +++++++++++++++++++++++++++
 pkgs/by-name/tl/tlescope/raylib.patch | 33 ++++++++++++
 2 files changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/tl/tlescope/package.nix
 create mode 100644 pkgs/by-name/tl/tlescope/raylib.patch

diff --git a/pkgs/by-name/tl/tlescope/package.nix b/pkgs/by-name/tl/tlescope/package.nix
new file mode 100644
index 000000000000..2026ab271916
--- /dev/null
+++ b/pkgs/by-name/tl/tlescope/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  writeShellScriptBin,
+  curl,
+  libGL,
+  libx11,
+  raylib,
+}:
+let
+  tlescope = stdenv.mkDerivation (finalAttrs: {
+    pname = "tlescope";
+    version = "3.9.3";
+
+    src = fetchFromGitHub {
+      owner = "aweeri";
+      repo = "TLEscope";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-3TmOuiL/57u5+to5CQN5+fjDozfAFvFgeymeiMtaDGc=";
+    };
+
+    patches = [
+      ./raylib.patch
+    ];
+
+    postPatch = ''
+      substituteInPlace Makefile --replace-fail "GIT_VERSION := " "GIT_VERSION := v${finalAttrs.version}#"
+    '';
+
+    buildInputs = [
+      curl
+      libGL
+      libx11
+      raylib
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/opt/TLEscope
+      cp -r dist/TLEscope-Linux-Portable/* $out/opt/TLEscope/
+      chmod 755 $out/opt/TLEscope/TLEscope
+
+      runHook postInstall
+    '';
+  });
+in
+(writeShellScriptBin "TLEscope" ''
+  # https://github.com/aweeri/TLEscope/blob/v3.9.3/Makefile#L151
+
+  USER_DIR="''${XDG_CONFIG_HOME:-$HOME/.config}/TLEscope"
+  INSTALL_DIR="${tlescope}/opt/TLEscope"
+
+  mkdir -p "$USER_DIR"
+
+  ln -sfn "$INSTALL_DIR/themes" "$USER_DIR/themes"
+  ln -sfn "$INSTALL_DIR/logo.png" "$USER_DIR/logo.png"
+
+  cd "$USER_DIR"
+  exec "$INSTALL_DIR/TLEscope" "$@"
+'').overrideAttrs
+  (_: {
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    meta = {
+      description = "Modern and interactive 3D/2D satellite position tracker based on real TLE data";
+      homepage = "https://tlescope.eu";
+      platforms = lib.platforms.linux;
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ noderyos ];
+    };
+  })
diff --git a/pkgs/by-name/tl/tlescope/raylib.patch b/pkgs/by-name/tl/tlescope/raylib.patch
new file mode 100644
index 000000000000..c5edceb619d7
--- /dev/null
+++ b/pkgs/by-name/tl/tlescope/raylib.patch
@@ -0,0 +1,33 @@
+diff --git a/Makefile b/Makefile
+index 95dcfc3..ee7f64c 100644
+--- a/Makefile
++++ b/Makefile
+@@ -19,17 +19,10 @@ else
+ 	LIB_WIN_PATH = -Ilib/raylib_win/include -Llib/raylib_win/lib -I$(MINGW_PREFIX)/include -L$(MINGW_PREFIX)/lib
+ endif
+ 
+-UNAME_M := $(shell uname -m)
+-ifeq ($(UNAME_M),aarch64)
+-LIB_LIN_PATH = -Ilib/raylib_lin_arm64/include -Llib/raylib_lin_arm64/lib
+-else
+-LIB_LIN_PATH = -Ilib/raylib_lin/include -Llib/raylib_lin/lib
+-endif
+-
+ SRC       = src/main.c src/astro.c src/config.c src/ui.c src/rotator.c
+ OBJ       = $(SRC:src/%.c=build/%.o)
+ 
+-LDFLAGS_LIN = $(LIB_LIN_PATH) -lraylib -lcurl -lGL -lm -lpthread -ldl -lrt -lX11
++LDFLAGS_LIN = -lraylib -lcurl -lGL -lm -lpthread -ldl -lrt -lX11
+ CURL_FIX = $(shell $(PKG_CONFIG_WIN) --libs --static libcurl 2>/dev/null | sed -e 's/-R[^ ]*//g' -e 's/-lzstd//g' || echo "-lcurl -lnghttp2 -lssl -lcrypto -lssh2 -lz -lcrypt32 -lwldap32 -lws2_32")
+ 
+ LDFLAGS_WIN = $(LIB_WIN_PATH) -lraylib -Wl,-Bstatic $(CURL_FIX) -lssp_nonshared -Wl,-Bdynamic -lzstd -lbcrypt -lsecur32 -liphlpapi -lopengl32 -lgdi32 -lwinmm -Wl,-Bstatic,--whole-archive -lwinpthread -Wl,--no-whole-archive,--allow-multiple-definition -mwindows
+@@ -121,7 +114,7 @@ bin/TLEscope-arm64.exe: $(SRC) | bin
+ 	$(CC_WIN) $(CFLAGS_WIN) -o $@ $^ $(LDFLAGS_WIN)
+ 
+ build/%.o: src/%.c | build
+-	$(CC_LINUX) $(CFLAGS) $(LIB_LIN_PATH) -c $< -o $@
++	$(CC_LINUX) $(CFLAGS) -c $< -o $@
+ 
+ build:
+ 	mkdir -p build
+
