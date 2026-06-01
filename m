From: "Bradon Kanyid (rattboi)" <rattboi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] noiz2sa: init at 0.52
Date: Mon, 01 Jun 2026 06:15:46 +0000
Message-ID: <526632.patch.f7f750bb012d@nixpkgs.nixlore.dev>
In-Reply-To: <526632@nixpkgs.nixlore.dev>
References: <526632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526632/commits/f7f750bb012ddc7f9581e7e402c3f32d5a226dc4
X-GitHub-Login: rattboi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noiz2sa/package.nix | 106 ++++++++++++++++++++++++++++
 1 file changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/no/noiz2sa/package.nix

diff --git a/pkgs/by-name/no/noiz2sa/package.nix b/pkgs/by-name/no/noiz2sa/package.nix
new file mode 100644
index 000000000000..530836afcbe0
--- /dev/null
+++ b/pkgs/by-name/no/noiz2sa/package.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  unzip,
+  pkg-config,
+  SDL,
+  SDL_mixer,
+  bulletml,
+  makeWrapper,
+}:
+
+let
+  debianVersion = "0.51a-13";
+  debianPatch =
+    patchname: extraArgs:
+    fetchpatch (
+      {
+        name = "${patchname}.patch";
+        url = "https://sources.debian.org/data/main/n/noiz2sa/${debianVersion}/debian/patches/${patchname}.patch";
+      }
+      // extraArgs
+    );
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "noiz2sa";
+  version = "0.52";
+
+  src = fetchurl {
+    url = "https://abagames.sakura.ne.jp/windows/noiz2sa${
+      lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
+    }.zip";
+    hash = "sha256-lZdZFAqAs8xxiUahGLaCX9UhjzGGE4pRp4GcX7k43/w=";
+  };
+
+  patches = [
+    (debianPatch "build" {
+      excludes = [
+        "src/bulletml/*"
+        "src/Makefile"
+      ];
+      hash = "sha256-EfKX0npjAE2gzdpdth2V0Qamj1BcxyB40IsxNq6KxaQ=";
+    })
+    (debianPatch "deg-out-of-range" {
+      hash = "sha256-4imehhIHC2E9XFzepxdyPE8Ga5DIAb94PmReRNOeEz4=";
+    })
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    unzip
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    SDL
+    SDL_mixer
+    bulletml
+  ];
+
+  sourceRoot = "noiz2sa";
+
+  buildPhase = ''
+    runHook preBuild
+
+    pushd src
+
+    $CC -c $(pkg-config --cflags sdl SDL_mixer) -O3 *.c
+    $CXX -c $(pkg-config --cflags sdl SDL_mixer) -O3 *.cc \
+      -I${bulletml}/include
+    $CC -o noiz2sa *.o \
+      $(pkg-config --libs sdl SDL_mixer) \
+      -L${bulletml}/lib -lbulletml -lstdc++ -lm
+
+    popd
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/games/noiz2sa
+    install -m755 src/noiz2sa $out/share/games/noiz2sa/noiz2sa-unwrapped
+    cp -r boss middle zako images sounds $out/share/games/noiz2sa/
+
+    makeWrapper $out/share/games/noiz2sa/noiz2sa-unwrapped $out/bin/noiz2sa \
+      --chdir "$out/share/games/noiz2sa"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Abstract shoot-em-up game";
+    homepage = "http://www.asahi-net.or.jp/~cs8k-cyu/windows/noiz2sa_e.html";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ rattboi ];
+    platforms = lib.platforms.linux;
+    mainProgram = "noiz2sa";
+  };
+})
