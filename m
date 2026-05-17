From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ascii-tetris: init at 0-unstable-2017-11-20
Date: Sun, 17 May 2026 17:33:08 +0000
Message-ID: <521312.patch.55c94994b0e7@nixpkgs.nixlore.dev>
In-Reply-To: <521312@nixpkgs.nixlore.dev>
References: <521312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521312/commits/55c94994b0e7579bf5610f1bebda4e0afdcbdb26
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ascii-tetris/package.nix | 37 ++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/as/ascii-tetris/package.nix

diff --git a/pkgs/by-name/as/ascii-tetris/package.nix b/pkgs/by-name/as/ascii-tetris/package.nix
new file mode 100644
index 000000000000..9b3ea822f50c
--- /dev/null
+++ b/pkgs/by-name/as/ascii-tetris/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ascii-tetris";
+  version = "0-unstable-2017-11-20";
+
+  src = fetchFromGitHub {
+    owner = "Gregwar";
+    repo = "ASCII-Tetris";
+    rev = "f983b0488a43bfea9ab1637f31596bbb94a1135e";
+    hash = "sha256-heIQQ/T7h9pZi4YvcbGVF1wX/dCiHCRPa2hNF/T/U+U=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 Tetris $out/bin/ascii-tetris
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "ASCII Tetris game written in C";
+    homepage = "https://github.com/Gregwar/ASCII-Tetris";
+    mainProgram = "ascii-tetris";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
