From: =?utf-8?q?Fl=C3=A1vio_Keglevich?= <fkeglevich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neuralnote init
Date: Fri, 27 Feb 2026 18:07:54 +0000
Message-ID: <494890.patch.cc1bc5970dbb@nixpkgs.nixlore.dev>
In-Reply-To: <494890@nixpkgs.nixlore.dev>
References: <494890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494890/commits/cc1bc5970dbb8401909b72e86eb68a28bbd6ce01
X-GitHub-Login: fkeglevich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neuralnote/package.nix | 98 ++++++++++++++++++++++++++
 1 file changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/ne/neuralnote/package.nix

diff --git a/pkgs/by-name/ne/neuralnote/package.nix b/pkgs/by-name/ne/neuralnote/package.nix
new file mode 100644
index 000000000000..d6ddc67dabf6
--- /dev/null
+++ b/pkgs/by-name/ne/neuralnote/package.nix
@@ -0,0 +1,98 @@
+{
+  stdenv,
+  fetchzip,
+  lib,
+  autoPatchelfHook,
+  makeWrapper,
+  libatomic_ops,
+  alsa-lib,
+  freetype,
+  libjack2,
+  libGL,
+  curl,
+  xorg,
+  fontconfig,
+}:
+stdenv.mkDerivation rec {
+  pname = "neuralnote";
+  version = "1.1.0";
+
+  srcs = [
+    (fetchzip {
+      name = "app";
+      url = "https://github.com/DamRsn/NeuralNote/releases/download/v${version}/NeuralNote_Standalone_Linux.zip";
+      sha256 = "sha256-Yi7Fj6kqTRAdwACUPvQwc5mqUMtkejkzGQCSLeWV8uU=";
+    })
+    (fetchzip {
+      name = "vst";
+      url = "https://github.com/DamRsn/NeuralNote/releases/download/v${version}/NeuralNote_VST3_Linux.zip";
+      sha256 = "sha256-nP7C0t21sQo9aR/7RR03uo60APvZHoGq7yT13jnohEI=";
+    })
+  ];
+
+  sourceRoot = ".";
+
+  buildInputs = [
+    libatomic_ops
+    alsa-lib
+    freetype
+    fontconfig
+    libjack2
+    libGL
+    curl
+    xorg.libX11
+    xorg.libXcursor
+    xorg.libXext
+    xorg.libXinerama
+    xorg.libXrender
+    xorg.libXrandr
+    xorg.libXdmcp
+    xorg.libXtst
+    stdenv.cc.cc.lib
+  ];
+
+  nativeBuildInputs = [makeWrapper autoPatchelfHook];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/vst3/NeuralNote.vst3
+    cp -r vst/Contents $out/lib/vst3/NeuralNote.vst3
+    
+    mkdir -p $out/bin/
+    mv ./app/NeuralNote ./app/$pname
+    install -m 755 -D ./app/$pname $out/bin/$pname
+
+    runHook postInstall
+  '';
+
+  postFixup = let
+    libPath = lib.makeLibraryPath [
+      libatomic_ops
+      alsa-lib
+      freetype
+      fontconfig
+      libjack2
+      libGL
+      curl
+      xorg.libX11
+      xorg.libXcursor
+      xorg.libXext
+      xorg.libXinerama
+      xorg.libXrender
+      xorg.libXrandr
+      xorg.libXdmcp
+      xorg.libXtst
+    ];
+  in ''
+    wrapProgram $out/bin/$pname \
+      --set LD_LIBRARY_PATH ${libPath}
+  '';
+
+  meta = with lib; {
+    description = "neuralnote";
+    homepage = "https://github.com/DamRsn/NeuralNote";
+    mainProgram = pname;
+    platforms = platforms.x86_64;
+  };
+}
