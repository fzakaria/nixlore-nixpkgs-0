From: "kqr" <a@xkqr.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] le: init at 1.16.8
Date: Wed, 03 Sep 2025 10:42:00 +0000
Message-ID: <439801.patch.dde6ae88c4c1@nixpkgs.nixlore.dev>
In-Reply-To: <439801@nixpkgs.nixlore.dev>
References: <439801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439801/commits/dde6ae88c4c132a80276a19842bc4537d6b6134a
X-GitHub-Login: kqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/le/package.nix | 64 ++++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/le/le/package.nix

diff --git a/pkgs/by-name/le/le/package.nix b/pkgs/by-name/le/le/package.nix
new file mode 100644
index 000000000000..1d671e5f2958
--- /dev/null
+++ b/pkgs/by-name/le/le/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  nix-update-script,
+  fetchFromGitHub,
+  automake,
+  autoconf,
+  gnulib,
+  gettext,
+  ncurses,
+  perl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "le";
+  version = "1.16.8";
+
+  src = fetchFromGitHub {
+    owner = "lavv17";
+    repo = "le";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-1V/IuvrqaqX4weRJnkY0JTMEhnB6hZCWuXtxlMl/6LU=";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeBuildInputs = [
+    automake
+    autoconf
+    gnulib
+    gettext
+    perl
+  ];
+  buildInputs = [ ncurses ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    ./autogen.sh \
+        --with-curses-include=${ncurses.dev}/include \
+        --with-curses-lib=${ncurses}/lib \
+        --prefix=$out
+
+    runHook postConfigure
+  '';
+
+  meta = {
+    description = "LE – full screen text editor inspired by Norton Editor";
+    homepage = "https://github.com/lavv17/le";
+    longDescription = ''
+      LE is a text editor which offers wide range of capabilities with a
+      simple interface. It has a pull down menu and a simple help system to
+      get started.
+
+      Among its features there are: various operations with stream and
+      rectangular blocks, search and replace with full regular expressions,
+      text formatting, undelete/uninsert, hex editing, tunable key sequences,
+      tunable colors, tunable syntax highlighting.
+    '';
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.unix;
+    mainProgram = "le";
+  };
+})
