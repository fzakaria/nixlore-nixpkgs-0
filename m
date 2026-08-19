From: "Zhaolun Yin" <yinzhaolun2012@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minesweeper-tui: init at 0.1.0
Date: Wed, 19 Aug 2026 12:55:55 +0000
Message-ID: <554299.patch.7fb09c1338f3@nixpkgs.nixlore.dev>
In-Reply-To: <554299@nixpkgs.nixlore.dev>
References: <554299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554299/commits/7fb09c1338f36062d8ef0633475d090c2a57841f
X-GitHub-Login: ZhaolunYin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minesweeper-tui/package.nix | 39 +++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/mi/minesweeper-tui/package.nix

diff --git a/pkgs/by-name/mi/minesweeper-tui/package.nix b/pkgs/by-name/mi/minesweeper-tui/package.nix
new file mode 100644
index 000000000000..b8b07aed979a
--- /dev/null
+++ b/pkgs/by-name/mi/minesweeper-tui/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ncurses,
+  pkg-config,
+}:
+
+stdenv.mkDerivation {
+  pname = "minesweeper-tui";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "ZhaolunYin";
+    repo = "minesweeper-tui";
+    rev = "a6075d3f54ab0e81c94b71e9b7f92b1030603668";
+    hash = "sha256-1cY1d3q6+/llsrLRN9UGodvNxXwbUDKuD2a5fxSCy20=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    ncurses
+  ];
+
+  installPhase = ''
+    install -Dm755 minesweeper $out/bin/minesweeper
+  '';
+
+  meta = {
+    description = "A TUI Minesweeper game written in C";
+    homepage = "https://github.com/ZhaolunYin/minesweeper-tui";
+    license = lib.licenses.mit;
+    mainProgram = "minesweeper";
+    platforms = lib.platforms.linux;
+  };
+}
