From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blocks: init at 0-unstable-2024-08-08
Date: Mon, 08 Dec 2025 15:58:53 +0000
Message-ID: <469023.patch.47280d9bee6e@nixpkgs.nixlore.dev>
In-Reply-To: <469023@nixpkgs.nixlore.dev>
References: <469023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469023/commits/47280d9bee6e5726a31ea2384606efe53a29b2e6
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blocks/package.nix | 109 +++++++++++++++++++++++++++++
 1 file changed, 109 insertions(+)
 create mode 100644 pkgs/by-name/bl/blocks/package.nix

diff --git a/pkgs/by-name/bl/blocks/package.nix b/pkgs/by-name/bl/blocks/package.nix
new file mode 100644
index 000000000000..4e378427fb09
--- /dev/null
+++ b/pkgs/by-name/bl/blocks/package.nix
@@ -0,0 +1,109 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  juce,
+  cmake,
+  pkg-config,
+  libx11,
+  libxrandr,
+  libxinerama,
+  libxext,
+  libxcursor,
+  libxtst,
+  freetype,
+  fontconfig,
+  curl,
+  alsa-lib,
+  expat,
+  nix-update-script,
+
+  buildVST3 ? true,
+  buildStandalone ? true,
+}:
+let
+  formats = lib.concatStringsSep " " [
+    (lib.optionalString buildVST3 "VST3")
+    (lib.optionalString buildStandalone "Standalone")
+  ];
+in
+stdenv.mkDerivation {
+  pname = "blocks";
+  version = "0-unstable-2024-08-08";
+
+  src = fetchFromGitHub {
+    owner = "dan-german";
+    repo = "blocks";
+    rev = "fae783735daa8cb1a0b8158508ccede4292639ae";
+    hash = "sha256-TxG4Gnpen+klAJUqbq+40Xzkxk/Osl41Vmc3u1WhIGs=";
+  };
+
+  preConfigure = ''
+    # JUCE submodule from upstream is too old
+    rm -r JUCE
+    ln -s ${juce.src} JUCE
+  '';
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "FORMATS AU VST3 Standalone" "FORMATS ${formats}" \
+      --replace-fail "juce::juce_recommended_lto_flags)" ") # Not forcing LTO"
+  '';
+
+  # https://github.com/dan-german/blocks/issues/39
+  cmakeBuildType = "Debug";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    libx11
+    libxrandr
+    libxinerama
+    libxext
+    libxcursor
+    libxtst
+    freetype
+    fontconfig
+    curl
+    alsa-lib
+    expat
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    pushd blocks_artefacts/Debug
+      ${lib.optionalString buildStandalone ''
+        install -Dm755 Standalone/blocks -t $out/bin
+      ''}
+
+      ${lib.optionalString buildVST3 ''
+        mkdir -p $out/lib/vst3
+        cp -r VST3/blocks.vst3 $out/lib/vst3
+      ''}
+    popd
+
+    runHook postInstall
+  '';
+
+  # Needed for standalone
+  NIX_LDFLAGS = [
+    "-lX11"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modular synthesizer audio plugin";
+    homepage = "https://www.soonth.com";
+    platforms = lib.platforms.linux;
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = [ lib.maintainers.mrtnvgr ];
+  }
+  // lib.optionalAttrs buildStandalone {
+    mainProgram = "blocks";
+  };
+}
