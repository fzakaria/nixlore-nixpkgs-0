From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alienwave: init at 0.4.0
Date: Thu, 08 Jan 2026 02:46:47 +0000
Message-ID: <477951.patch.f08118036fec@nixpkgs.nixlore.dev>
In-Reply-To: <477951@nixpkgs.nixlore.dev>
References: <477951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477951/commits/f08118036fec5b7037ed0c6f6d1503a1a33497ae
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alienwave/package.nix | 50 +++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/al/alienwave/package.nix

diff --git a/pkgs/by-name/al/alienwave/package.nix b/pkgs/by-name/al/alienwave/package.nix
new file mode 100644
index 000000000000..2158e185b6c6
--- /dev/null
+++ b/pkgs/by-name/al/alienwave/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "alienwave";
+  version = "0.4.0";
+
+  src = fetchurl {
+    url = "https://www.alessandropira.org/alienwave/alienwave-${finalAttrs.version}.tar.gz";
+    hash = "sha256-nzF8+g+r+Y5cR9x5P26028oLbmXhNuBmGrwmfOcg/EQ=";
+  };
+
+  strictDeps = true;
+
+  buildInputs = [ ncurses ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    $CC $CPPFLAGS $CFLAGS \
+      main.c blit.c aliens.c xzarna.c fire.c shield.c levels.c util.c \
+      -o alienwave \
+      $LDFLAGS -lncurses
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 alienwave -t "$out/bin"
+    install -Dm644 README STORY -t "$out/share/doc/alienwave"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Simple ncurses shoot-'em-up game";
+    homepage = "https://www.alessandropira.org/alienwave/aw.html";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ Zaczero ];
+    mainProgram = "alienwave";
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
