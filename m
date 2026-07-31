From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] airplay-cli: init at 0.5.2
Date: Fri, 31 Jul 2026 10:02:22 +0000
Message-ID: <547702.patch.ad9af247dbce@nixpkgs.nixlore.dev>
In-Reply-To: <547702@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702/commits/ad9af247dbce7d131d71df9759b4c58b9372eaf6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airplay-cli/package.nix | 74 +++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/ai/airplay-cli/package.nix

diff --git a/pkgs/by-name/ai/airplay-cli/package.nix b/pkgs/by-name/ai/airplay-cli/package.nix
new file mode 100644
index 000000000000..0c5e395b747b
--- /dev/null
+++ b/pkgs/by-name/ai/airplay-cli/package.nix
@@ -0,0 +1,74 @@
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
+stdenv.mkDerivation (finalAttrs: {
+  pname = "airplay-cli";
+  version = "0.5.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "music-assistant";
+    repo = "airplay-cli";
+    # we try to closely match the version used in the last music-assistant release from
+    # https://github.com/music-assistant/server/blob/stable/Dockerfile#L7
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-0IY6KWPZNkHTIuC2zIjG5qp2PqdscQSEjbUsKfnyRU0=";
+  };
+
+  postPatch = ''
+    # the most security critical part we build ourself
+    rm -r libraop/libopenssl/
+
+    # easen debugging and we strip ourselves, too
+    substituteInPlace Makefile \
+      --replace-fail "LDFLAGS += -s" "LDFLAGS +="
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # on darwin the direct dlopen to system libcrypto crashes with
+    # WARNING: /nix/store/.../bin/cliraop is loading libcrypto in an unsafe way
+    # Abort trap: 6
+    substituteInPlace libraop/crosstools/src/cross_ssl.c \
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
+    cp bin/cliairplay-${host}-${stdenv.hostPlatform.uname.processor} $out/bin/cliairplay
+  '';
+
+  meta = {
+    description = "Unified command-line binary for streaming to AirPlay 1 (RAOP) and AirPlay 2 devices";
+    homepage = "https://github.com/music-assistant/airplay-cli";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    mainProgram = "cliairplay";
+    platforms = with lib.platforms; linux ++ darwin;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
