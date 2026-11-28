From: "Lukas Wurzinger" <lukas@wrz.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] realrtcw: init at 5.44c
Date: Sat, 28 Nov 2026 15:43:28 +0000
Message-ID: <594611.patch.80c15ae78c93@nixpkgs.nixlore.dev>
In-Reply-To: <594611@nixpkgs.nixlore.dev>
References: <594611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594611/commits/80c15ae78c930219a07db6095db177b24c3594d3
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/realrtcw/package.nix | 100 +++++++++++++++++++++++++++
 1 file changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/re/realrtcw/package.nix

diff --git a/pkgs/by-name/re/realrtcw/package.nix b/pkgs/by-name/re/realrtcw/package.nix
new file mode 100644
index 000000000000..bc5cf642df6a
--- /dev/null
+++ b/pkgs/by-name/re/realrtcw/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+  nix-update-script,
+
+  ffmpeg,
+  sdl3,
+  opusfile,
+  libvorbis,
+  zlib,
+  openal-soft,
+  freetype,
+  libjpeg,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "realrtcw";
+  version = "5.44c";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "wolfetplayer";
+    repo = "RealRTCW";
+    tag = finalAttrs.version;
+    hash = "sha256-L1/Fk8AHoGNvrOJrMASHztm2SwOFpq2LPRR0lPBO+0c=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    ffmpeg
+    sdl3
+    opusfile
+    libvorbis
+    zlib
+    openal-soft
+    freetype
+    libjpeg
+  ];
+
+  NIX_LDFLAGS = "-lSDL3";
+
+  makeFlags = [
+    "USE_INTERNAL_LIBS=0"
+    "COPYDIR=$(out)/lib/realrtcw"
+  ];
+
+  installTargets = [ "copyfiles" ];
+
+  preInstall = ''
+    mkdir -p "$out/lib/realrtcw" "$out/bin"
+  '';
+
+  postInstall = ''
+    bins=("$out/lib/realrtcw/RealRTCW."*)
+    if [[ ''${#bins[@]} -eq 0 ]]; then
+      echo "fatal: no executables found" >&2
+      exit 1
+    fi
+    if [[ ''${#bins[@]} -gt 1 ]]; then
+      echo "fatal: multiple executables found: ''${bins[*]}" >&2
+      exit 1
+    fi
+    makeWrapper "''${bins[0]}" "$out/bin/realrtcw" --argv0 "''${bins[0]}"
+
+    install -Dm644 misc/iortcw.svg "$out/share/icons/hicolor/scalable/apps/realrtcw.svg"
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "realrtcw";
+      exec = "realrtcw";
+      icon = "realrtcw";
+      desktopName = "RealRTCW";
+      comment = finalAttrs.meta.description;
+      categories = [ "Game" ];
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "RealRTCW mod based on ioRTCW engine";
+    homepage = "https://github.com/wolfetplayer/RealRTCW";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "realrtcw";
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.lukaswrz ];
+  };
+})
