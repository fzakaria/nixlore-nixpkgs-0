From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ascii-dash: init at 1.3
Date: Thu, 08 Jan 2026 01:51:53 +0000
Message-ID: <477933.patch.e8634429c1f5@nixpkgs.nixlore.dev>
In-Reply-To: <477933@nixpkgs.nixlore.dev>
References: <477933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477933/commits/e8634429c1f58a7043cca020aaf22d552e16878d
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ascii-dash/package.nix | 77 ++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/as/ascii-dash/package.nix

diff --git a/pkgs/by-name/as/ascii-dash/package.nix b/pkgs/by-name/as/ascii-dash/package.nix
new file mode 100644
index 000000000000..6afaf9811f3c
--- /dev/null
+++ b/pkgs/by-name/as/ascii-dash/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  cmake,
+  makeWrapper,
+  ncurses,
+  SDL2,
+  SDL2_mixer,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ascii-dash";
+  version = "1.3";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/ascii-dash/ASCII-DASH-${finalAttrs.version}.zip";
+    hash = "sha256-PoMYWQjvzsoI/CEm3CIkOE5TK3iCnpM2/uM4pGGdvL0=";
+  };
+
+  strictDeps = true;
+
+  sourceRoot = "source/ASCII-DASH-${finalAttrs.version}";
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+  ];
+
+  buildInputs = [
+    ncurses
+    SDL2
+    SDL2_mixer
+  ];
+
+  NIX_CFLAGS_COMPILE = [ "-Wno-error" ];
+
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  checkPhase = ''
+    runHook preCheck
+
+    ./main --help | grep -Fq "usage:"
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -d "$out/libexec/ascii-dash" "$out/share/ascii-dash"
+    install -Dm755 main "$out/libexec/ascii-dash/ascii-dash"
+    cp -a ../data "$out/share/ascii-dash/"
+    cp -a ../sounds "$out/share/ascii-dash/"
+
+    install -Dm644 ../README.md ../README.txt -t "$out/share/doc/ascii-dash"
+    install -Dm644 ../COPYING -t "$out/share/licenses/ascii-dash"
+
+    makeWrapper "$out/libexec/ascii-dash/ascii-dash" "$out/bin/ascii-dash" \
+      --chdir "$out/share/ascii-dash"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Remake of BOULDER DASH with NCurses";
+    homepage = "https://sourceforge.net/projects/ascii-dash/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Zaczero ];
+    mainProgram = "ascii-dash";
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
