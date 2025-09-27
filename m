From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tetrix: init at 2.5-unstable-2025-11-23
Date: Sat, 27 Sep 2025 13:57:09 +0000
Message-ID: <446648.patch.9f0128dc8370@nixpkgs.nixlore.dev>
In-Reply-To: <446648@nixpkgs.nixlore.dev>
References: <446648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446648/commits/9f0128dc83703d264bbc33b60f6fb48832756d9c
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetrix/package.nix | 64 ++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/te/tetrix/package.nix

diff --git a/pkgs/by-name/te/tetrix/package.nix b/pkgs/by-name/te/tetrix/package.nix
new file mode 100644
index 000000000000..a703dc3095b8
--- /dev/null
+++ b/pkgs/by-name/te/tetrix/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  asciidoctor,
+  fetchFromGitLab,
+  makeWrapper,
+  ncurses,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation {
+  pname = "tetrix";
+  version = "2.5-unstable-2025-11-23";
+
+  src = fetchFromGitLab {
+    owner = "esr";
+    repo = "tetrix";
+    rev = "01f3d8634ad59bc32eb18e21f778ac9b111a8590";
+    hash = "sha256-IGXqi3AqUHPI6xLaD4CpYOqp4r6Uk0aE/UyZ0/yEw0Q=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "/usr/bin" "${placeholder "out"}/libexec" \
+      --replace-fail "/usr/share" "${placeholder "out"}/share"
+  '';
+
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    asciidoctor
+    makeWrapper
+  ];
+  buildInputs = [ ncurses ];
+
+  buildFlags = [
+    "tetrix"
+    "tetrix.6"
+  ];
+
+  preInstall = ''
+    mkdir -p $out/bin $out/libexec $out/share/man/man6
+  '';
+
+  # Store scores in the XDG state dir
+  makeFlags = [ "SCORE_FILE=.TetScores" ];
+  postInstall = ''
+    makeWrapper $out/libexec/tetrix $out/bin/tetrix --run \
+      'set -e; state="''${XDG_STATE_HOME:-$HOME/.local/state}/tetrix"; mkdir -p "$state"; cd "$state"'
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Curses-based Tetris clone";
+    homepage = "https://gitlab.com/esr/tetrix";
+    changelog = "https://gitlab.com/esr/tetrix/-/blob/master/NEWS.adoc";
+    license = lib.licenses.bsd2;
+    mainProgram = "tetrix";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ Zaczero ];
+  };
+}
