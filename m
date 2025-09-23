From: "Ivy Fan-Chiang" <dev@ivyfanchiang.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harmonoid: init at 0.3.10
Date: Tue, 23 Sep 2025 03:13:02 +0000
Message-ID: <445392.patch.108ef9653fff@nixpkgs.nixlore.dev>
In-Reply-To: <445392@nixpkgs.nixlore.dev>
References: <445392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445392/commits/108ef9653fff16264441347bf0fa861f2ad8177b
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Emily Trau <emily@downunderctf.com>
---
 pkgs/by-name/ha/harmonoid/package.nix | 103 ++++++++++++++++++++++++++
 1 file changed, 103 insertions(+)
 create mode 100644 pkgs/by-name/ha/harmonoid/package.nix

diff --git a/pkgs/by-name/ha/harmonoid/package.nix b/pkgs/by-name/ha/harmonoid/package.nix
new file mode 100644
index 000000000000..599b30fe749c
--- /dev/null
+++ b/pkgs/by-name/ha/harmonoid/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  undmg,
+  autoPatchelfHook,
+  makeWrapper,
+  cairo,
+  gdk-pixbuf,
+  gtk3,
+  libz,
+  pango,
+  harfbuzz,
+  atkmm,
+  libcxx,
+  mpv-unwrapped,
+}:
+let
+  version = "0.3.10";
+  url_base = "https://github.com/alexmercerind2/harmonoid-releases/releases/download/v${version}";
+  url =
+    rec {
+      x86_64-linux = "${url_base}/harmonoid-linux-x86_64.tar.gz";
+      x86_64-darwin = "${url_base}/harmonoid-macos-universal.dmg";
+      aarch64-darwin = x86_64-darwin;
+    }
+    .${stdenv.hostPlatform.system}
+      or (throw "${stdenv.hostPlatform.system} is an unsupported platform");
+  hash =
+    rec {
+      x86_64-linux = "sha256-GTF9KrcTolCc1w/WT0flwlBCBitskFPaJuNUdxCW9gs=";
+      x86_64-darwin = "sha256-7qcUnYBasUqisEW56fq4JGgojBmfqycrDIMpCCWLxlc=";
+      aarch64-darwin = x86_64-darwin;
+    }
+    .${stdenv.hostPlatform.system};
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "harmonoid";
+  inherit version;
+
+  src = fetchurl {
+    inherit url hash;
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    undmg
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    cairo
+    gdk-pixbuf
+    gtk3
+    libz
+    pango
+    harfbuzz
+    atkmm
+    libcxx
+  ];
+
+  installPhase = ''
+    runHook preInstall
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p $out
+    cp -r bin $out
+    mkdir -p $out
+    cp -r share $out
+    wrapProgram $out/bin/harmonoid --prefix LD_LIBRARY_PATH : $out/share/harmonoid/lib:${
+      lib.makeLibraryPath [ mpv-unwrapped ]
+    }
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    cp -r . $out/Applications/Harmonoid.app
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Plays & manages your music library";
+    homepage = "https://harmonoid.com/";
+    changelog = "https://github.com/harmonoid/harmonoid/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ ivyfanchiang ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    license = {
+      fullName = "PolyForm Strict License 1.0.0";
+      url = "https://polyformproject.org/licenses/strict/1.0.0/";
+      free = false;
+    };
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
