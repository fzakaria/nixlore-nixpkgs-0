From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] libraop: init at 0-unstable-2026-02-09
Date: Fri, 20 Feb 2026 03:00:52 +0000
Message-ID: <492341.patch.7abc4361f831@nixpkgs.nixlore.dev>
In-Reply-To: <492341@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341/commits/7abc4361f83145c9a8089b230a910a919e170fab
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libraop/link-libssl.diff | 15 +++++
 pkgs/by-name/li/libraop/package.nix      | 83 ++++++++++++++++++++++++
 2 files changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/li/libraop/link-libssl.diff
 create mode 100644 pkgs/by-name/li/libraop/package.nix

diff --git a/pkgs/by-name/li/libraop/link-libssl.diff b/pkgs/by-name/li/libraop/link-libssl.diff
new file mode 100644
index 000000000000..975826c30276
--- /dev/null
+++ b/pkgs/by-name/li/libraop/link-libssl.diff
@@ -0,0 +1,15 @@
+diff --git a/Makefile b/Makefile
+index 7d735b8..c3ea73a 100644
+--- a/Makefile
++++ b/Makefile
+@@ -68,7 +68,9 @@ OBJECTS_BIN += $(patsubst %.cpp,$(BUILDDIR)/%.o,$(filter %.cpp,$(SOURCES_BIN)))
+ 
+ LIBRARY	= $(CODECS)/$(HOST)/$(PLATFORM)/libcodecs.a $(MDNS)/$(HOST)/$(PLATFORM)/libmdns.a
+ 
+-ifneq ($(STATIC),)
++ifeq ($(STATIC),)
++LDFLAGS += -lcrypto
++else
+ LIBRARY	+= $(OPENSSL)/libopenssl.a
+ DEFINES += -DSSL_STATIC_LIB
+ endif
diff --git a/pkgs/by-name/li/libraop/package.nix b/pkgs/by-name/li/libraop/package.nix
new file mode 100644
index 000000000000..036cc1e311da
--- /dev/null
+++ b/pkgs/by-name/li/libraop/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  fetchFromGitHub,
+  openssl,
+  stdenv,
+}:
+
+let
+  host =
+    if stdenv.hostPlatform.isLinux then
+      "linux"
+    else if stdenv.hostPlatform.isDarwin then
+      "macos"
+    else
+      throw "libraop does not support this platform, yet";
+in
+stdenv.mkDerivation {
+  pname = "libraop";
+  version = "0-unstable-2026-02-09";
+
+  src = fetchFromGitHub {
+    owner = "music-assistant";
+    repo = "libraop";
+    # we try to closely match the commit used in the last music-assistant release from
+    # https://github.com/music-assistant/server/tree/stable/music_assistant/providers/airplay/bin
+    rev = "f49284282ea4ea740d07fabc230b4182f8c69a74";
+    fetchSubmodules = true;
+    hash = "sha256-m1ll5vRZx4d/5IWCG24yY/SWEIIz2k/iU84vQKHlCdo=";
+  };
+
+  patches = [
+    # https://github.com/philippe44/libraop/pull/48
+    ./link-libssl.diff
+  ];
+
+  postPatch = ''
+    # the most security critical part we build ourself
+    rm -r libopenssl/
+
+    # do not confuse the prebuilt binaries with the ones we build
+    rm bin/*
+
+    # easen debugging and we strip ourselves, too
+    substituteInPlace Makefile \
+      --replace-fail "LDFLAGS += -s" "LDFLAGS +="
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # on darwin the direct dlopen to system libcrypto crashes with
+    # WARNING: /nix/store/.../bin/cliraop is loading libcrypto in an unsafe way
+    # Abort trap: 6
+    substituteInPlace crosstools/src/cross_ssl.c \
+      --replace-fail '"libcrypto.dylib"' '"${lib.getLib openssl}/lib/libcrypto.dylib"' \
+      --replace-fail '"libssl.dylib"' '"${lib.getLib openssl}/lib/libssl.dylib"'
+  '';
+
+  buildInputs = [
+    openssl
+  ];
+
+  makeFlags = [
+    "HOST=${host}"
+    "PLATFORM=${stdenv.hostPlatform.uname.processor}"
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp bin/cliraop-${host}-${stdenv.hostPlatform.uname.processor} $out/bin/cliraop
+  '';
+
+  meta = {
+    description = "RAOP player and library (AirPlay)";
+    homepage = "https://github.com/music-assistant/libraop";
+    # https://github.com/philippe44/libraop/issues/36
+    license = with lib.licenses; [
+      gpl2Only
+      mit
+    ];
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    mainProgram = "cliraop";
+    platforms = with lib.platforms; linux ++ darwin;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
