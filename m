From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] berk76-tetris: init at 1.1.0
Date: Mon, 18 May 2026 18:11:10 +0000
Message-ID: <521659.patch.ada6b0da22c7@nixpkgs.nixlore.dev>
In-Reply-To: <521659@nixpkgs.nixlore.dev>
References: <521659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521659/commits/ada6b0da22c7a5ed4ab179d7ffa0f8996ed3936e
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/berk76-tetris/package.nix | 48 +++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/be/berk76-tetris/package.nix

diff --git a/pkgs/by-name/be/berk76-tetris/package.nix b/pkgs/by-name/be/berk76-tetris/package.nix
new file mode 100644
index 000000000000..625c7f1df09c
--- /dev/null
+++ b/pkgs/by-name/be/berk76-tetris/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "berk76-tetris";
+  version = "1.1.0-unstable-2024-11-24";
+
+  src = fetchFromGitHub {
+    owner = "oldcompcz";
+    repo = "tetris";
+    rev = "31d441a840dff7ad3839087b9a5a594250841342";
+    hash = "sha256-B5IYXT6Z3zbeG9lG7rflQvFnvOI/vse6L2Orv5dWlHg=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [ ncurses ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    make -f Makefile.con
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 Tetris $out/bin/tetris
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "ASCII Art Tetris";
+    homepage = "https://github.com/oldcompcz/tetris";
+    mainProgram = "tetris";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
