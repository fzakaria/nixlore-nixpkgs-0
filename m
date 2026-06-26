From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hasciicam: init at 2.5.0
Date: Fri, 26 Jun 2026 09:49:34 +0000
Message-ID: <535568.patch.42e61e1e4a63@nixpkgs.nixlore.dev>
In-Reply-To: <535568@nixpkgs.nixlore.dev>
References: <535568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535568/commits/42e61e1e4a635cb785177b1d717f7fe65f952a58
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hasciicam/package.nix | 63 +++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ha/hasciicam/package.nix

diff --git a/pkgs/by-name/ha/hasciicam/package.nix b/pkgs/by-name/ha/hasciicam/package.nix
new file mode 100644
index 000000000000..ed85132e622f
--- /dev/null
+++ b/pkgs/by-name/ha/hasciicam/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  SDL2,
+  libx11,
+  ncurses,
+  nix-update-script,
+  enableSDL ? true,
+  enableGUI ? true,
+  enableX11 ? stdenv.hostPlatform.isLinux,
+  enableCurses ? true,
+  enableTests ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hasciicam";
+  version = "2.5.0";
+
+  src = fetchFromGitHub {
+    owner = "dyne";
+    repo = "hasciicam";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-agwNuIxO+o4HHkjd3TikYuVNgO0vlDPikcZoLDVLCUc=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs =
+    lib.optionals enableSDL [ SDL2 ]
+    ++ lib.optionals enableX11 [ libx11 ]
+    ++ lib.optionals enableCurses [ ncurses ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "HASCIICAM_ENABLE_TESTS" enableTests)
+    (lib.cmakeBool "HASCIICAM_ENABLE_SDL" enableSDL)
+    (lib.cmakeBool "HASCIICAM_ENABLE_GUI" enableGUI)
+    (lib.cmakeBool "HASCIICAM_ENABLE_X11" enableX11)
+    (lib.cmakeBool "HASCIICAM_ENABLE_CURSES" enableCurses)
+  ];
+
+  doCheck = enableTests;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "ASCII art webcam and video viewer";
+    homepage = "https://github.com/dyne/hasciicam";
+    changelog = "https://github.com/dyne/hasciicam/releases/tag/v${finalAttrs.version}";
+    mainProgram = "hasciicam";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
