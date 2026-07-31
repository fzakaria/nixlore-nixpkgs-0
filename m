From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] libraop: drop
Date: Fri, 31 Jul 2026 10:02:32 +0000
Message-ID: <547702.patch.0e6af729493a@nixpkgs.nixlore.dev>
In-Reply-To: <547702@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702/commits/0e6af729493a33ae277fb46206c955529c29603a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libraop/link-libssl.diff | 15 -----
 pkgs/by-name/li/libraop/package.nix      | 83 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 3 files changed, 1 insertion(+), 98 deletions(-)
 delete mode 100644 pkgs/by-name/li/libraop/link-libssl.diff
 delete mode 100644 pkgs/by-name/li/libraop/package.nix

diff --git a/pkgs/by-name/li/libraop/link-libssl.diff b/pkgs/by-name/li/libraop/link-libssl.diff
deleted file mode 100644
index 975826c30276..000000000000
--- a/pkgs/by-name/li/libraop/link-libssl.diff
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/Makefile b/Makefile
-index 7d735b8..c3ea73a 100644
---- a/Makefile
-+++ b/Makefile
-@@ -68,7 +68,9 @@ OBJECTS_BIN += $(patsubst %.cpp,$(BUILDDIR)/%.o,$(filter %.cpp,$(SOURCES_BIN)))
- 
- LIBRARY	= $(CODECS)/$(HOST)/$(PLATFORM)/libcodecs.a $(MDNS)/$(HOST)/$(PLATFORM)/libmdns.a
- 
--ifneq ($(STATIC),)
-+ifeq ($(STATIC),)
-+LDFLAGS += -lcrypto
-+else
- LIBRARY	+= $(OPENSSL)/libopenssl.a
- DEFINES += -DSSL_STATIC_LIB
- endif
diff --git a/pkgs/by-name/li/libraop/package.nix b/pkgs/by-name/li/libraop/package.nix
deleted file mode 100644
index 580213bc0865..000000000000
--- a/pkgs/by-name/li/libraop/package.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  openssl,
-  stdenv,
-}:
-
-let
-  host =
-    if stdenv.hostPlatform.isLinux then
-      "linux"
-    else if stdenv.hostPlatform.isDarwin then
-      "macos"
-    else
-      throw "libraop does not support this platform, yet";
-in
-stdenv.mkDerivation {
-  pname = "libraop";
-  version = "0-unstable-2026-02-20";
-
-  src = fetchFromGitHub {
-    owner = "music-assistant";
-    repo = "libraop";
-    # we try to closely match the commit used in the last music-assistant release from
-    # https://github.com/music-assistant/server/tree/stable/music_assistant/providers/airplay/bin
-    rev = "df3c055674c147eeaa9307b7d554b9d46ed6418a";
-    fetchSubmodules = true;
-    hash = "sha256-zD1DggBQjbiD7B/u0hmogXj8NhrzYgVXMyzvHkaM4Hg=";
-  };
-
-  patches = [
-    # https://github.com/philippe44/libraop/pull/48
-    ./link-libssl.diff
-  ];
-
-  postPatch = ''
-    # the most security critical part we build ourself
-    rm -r libopenssl/
-
-    # do not confuse the prebuilt binaries with the ones we build
-    rm bin/*
-
-    # easen debugging and we strip ourselves, too
-    substituteInPlace Makefile \
-      --replace-fail "LDFLAGS += -s" "LDFLAGS +="
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # on darwin the direct dlopen to system libcrypto crashes with
-    # WARNING: /nix/store/.../bin/cliraop is loading libcrypto in an unsafe way
-    # Abort trap: 6
-    substituteInPlace crosstools/src/cross_ssl.c \
-      --replace-fail '"libcrypto.dylib"' '"${lib.getLib openssl}/lib/libcrypto.dylib"' \
-      --replace-fail '"libssl.dylib"' '"${lib.getLib openssl}/lib/libssl.dylib"'
-  '';
-
-  buildInputs = [
-    openssl
-  ];
-
-  makeFlags = [
-    "HOST=${host}"
-    "PLATFORM=${stdenv.hostPlatform.uname.processor}"
-  ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp bin/cliraop-${host}-${stdenv.hostPlatform.uname.processor} $out/bin/cliraop
-  '';
-
-  meta = {
-    description = "RAOP player and library (AirPlay)";
-    homepage = "https://github.com/music-assistant/libraop";
-    # https://github.com/philippe44/libraop/issues/36
-    license = with lib.licenses; [
-      gpl2Only
-      mit
-    ];
-    maintainers = with lib.maintainers; [ SuperSandro2000 ];
-    mainProgram = "cliraop";
-    platforms = with lib.platforms; linux ++ darwin;
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e26605c2c7ea..aa4fae041125 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1376,6 +1376,7 @@ mapAliases {
   libqtdbusmock = warnAlias "'libqtdbusmock' has been renamed to 'libsForQt5.libqtdbusmock'" libsForQt5.libqtdbusmock; # Added 2026-03-10
   libqtdbustest = warnAlias "'libqtdbustest' has been renamed to 'libsForQt5.libqtdbustest'" libsForQt5.libqtdbustest; # Added 2026-03-10
   libquotient = throw "'libquotient' for qt5 was removed as upstream removed qt5 support. Consider explicitly upgrading to qt6 'libquotient'"; # Converted to throw 2025-07-04
+  libraop = throw "'libraop' has been removed because Music-Assistant switched fully to airplay-cli"; # Added 2026-07-31
   LibreArp = throw "'LibreArp' has been renamed to/replaced by 'librearp'"; # Converted to throw 2025-10-27
   LibreArp-lv2 = throw "'LibreArp-lv2' has been renamed to/replaced by 'librearp-lv2'"; # Converted to throw 2025-10-27
   ####
