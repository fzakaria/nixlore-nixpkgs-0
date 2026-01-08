From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abe: init at 1.1
Date: Thu, 08 Jan 2026 00:27:27 +0000
Message-ID: <477913.patch.be1689deae1a@nixpkgs.nixlore.dev>
In-Reply-To: <477913@nixpkgs.nixlore.dev>
References: <477913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477913/commits/be1689deae1a7bc9ef922d5e3effe22e88647976
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abe/package.nix | 67 +++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ab/abe/package.nix

diff --git a/pkgs/by-name/ab/abe/package.nix b/pkgs/by-name/ab/abe/package.nix
new file mode 100644
index 000000000000..75e73237b8b3
--- /dev/null
+++ b/pkgs/by-name/ab/abe/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  SDL,
+  SDL_mixer,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "abe";
+  version = "1.1";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/abe/abe/abe-${finalAttrs.version}/abe-${finalAttrs.version}.tar.gz";
+    hash = "sha256-Kx1DleV5tj0rzAxyHtY4dLSVY6KwUPJpD1MwV1rBp+0=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    SDL
+  ];
+  buildInputs = [
+    SDL
+    SDL_mixer
+  ];
+
+  NIX_CFLAGS_COMPILE = [ "-std=gnu89" ];
+
+  hardeningDisable = [ "format" ];
+
+  # Needs SDL init even for --help, so force dummy drivers for a non-interactive test.
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  checkPhase = ''
+    runHook preCheck
+
+    SDL_VIDEODRIVER=dummy SDL_AUDIODRIVER=dummy HOME=$(mktemp -d) ./src/abe --help \
+      | grep -Fq "Show this help message."
+
+    runHook postCheck
+  '';
+
+  postInstall = ''
+    install -d "$out/share/abe"
+    cp -a images maps sounds "$out/share/abe/"
+
+    install -Dm644 README AUTHORS ChangeLog NEWS -t "$out/share/doc/abe"
+
+    install -d "$out/libexec"
+    mv "$out/bin/abe" "$out/libexec/abe"
+
+    makeWrapper "$out/libexec/abe" "$out/bin/abe" \
+      --chdir "$out/share/abe"
+  '';
+
+  meta = {
+    description = "Side-scrolling platform game written using SDL";
+    homepage = "https://abe.sourceforge.net/";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ Zaczero ];
+    mainProgram = "abe";
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
