From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alienblaster: init at 1.1.0
Date: Thu, 08 Jan 2026 02:43:18 +0000
Message-ID: <477949.patch.1ffb84bfbc72@nixpkgs.nixlore.dev>
In-Reply-To: <477949@nixpkgs.nixlore.dev>
References: <477949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477949/commits/1ffb84bfbc72ce7e3939500f79f592fe2ea068d3
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alienblaster/package.nix | 72 ++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/al/alienblaster/package.nix

diff --git a/pkgs/by-name/al/alienblaster/package.nix b/pkgs/by-name/al/alienblaster/package.nix
new file mode 100644
index 000000000000..80725d92ae05
--- /dev/null
+++ b/pkgs/by-name/al/alienblaster/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  SDL,
+  SDL_mixer,
+  makeWrapper,
+  xorg,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "alienblaster";
+  version = "1.1.0";
+
+  src = fetchurl {
+    url = "http://www.schwardtnet.de/alienblaster/archives/alienblaster-${finalAttrs.version}.tgz";
+    hash = "sha256-xAgVSMBazdkt9NchxVb28sGKYOK/XFE8sYaQrZ12mYA=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+    xorg.makedepend
+  ];
+
+  buildInputs = [
+    SDL
+    SDL_mixer
+  ];
+
+  makeFlags = [
+    "-C"
+    "src"
+    "COMPILER=${stdenv.cc.targetPrefix}c++"
+    "OPTIMIZATION="
+  ];
+
+  preBuild = ''
+    makeFlagsArray+=(
+      "SDL_FLAGS=$($PKG_CONFIG --cflags sdl) -I${SDL_mixer.dev}/include/SDL"
+      "SDL_LIBS=$($PKG_CONFIG --libs sdl) -lSDL_mixer"
+    )
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 alienBlaster "$out/libexec/alienblaster/alienblaster"
+    install -d "$out/share/alienblaster"
+    cp -a cfg images sound "$out/share/alienblaster/"
+
+    makeWrapper "$out/libexec/alienblaster/alienblaster" "$out/bin/alienblaster" \
+      --chdir "$out/share/alienblaster"
+
+    install -Dm644 AUTHORS CHANGELOG README VERSION -t "$out/share/doc/alienblaster"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "2D space shooter game using SDL";
+    homepage = "http://www.schwardtnet.de/alienblaster/";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ Zaczero ];
+    mainProgram = "alienblaster";
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
