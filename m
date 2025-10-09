From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cutechess: move to by-name, modernize
Date: Thu, 09 Oct 2025 10:43:53 +0000
Message-ID: <450242.patch.f9942d9ea9ea@nixpkgs.nixlore.dev>
In-Reply-To: <450242@nixpkgs.nixlore.dev>
References: <450242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450242/commits/f9942d9ea9eaec0dd755cc6961027062826524be
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cutechess/package.nix | 45 ++++++++++++++++++++++++++
 pkgs/games/cutechess/default.nix      | 46 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 45 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/cu/cutechess/package.nix
 delete mode 100644 pkgs/games/cutechess/default.nix

diff --git a/pkgs/by-name/cu/cutechess/package.nix b/pkgs/by-name/cu/cutechess/package.nix
new file mode 100644
index 000000000000..01156db18db4
--- /dev/null
+++ b/pkgs/by-name/cu/cutechess/package.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  qt5,
+  lib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cutechess";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "cutechess";
+    repo = "cutechess";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vhS3Eenxcq7D8E5WVON5C5hCTytcEVbYUeuCkfB0apA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    qt5.qtbase
+  ];
+
+  postInstall = ''
+    install -Dm555 cutechess{,-cli} -t $out/bin/
+    install -Dm444 libcutechess.a -t $out/lib/
+    install -Dm444 $src/docs/cutechess-cli.6 -t $out/share/man/man6/
+    install -Dm444 $src/docs/cutechess-engines.json.5 -t $out/share/man/man5/
+  '';
+
+  meta = {
+    description = "GUI, CLI, and library for playing chess";
+    homepage = "https://cutechess.com/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ ];
+    platforms = with lib.platforms; (linux ++ windows);
+    mainProgram = "cutechess";
+  };
+})
diff --git a/pkgs/games/cutechess/default.nix b/pkgs/games/cutechess/default.nix
deleted file mode 100644
index 059c330f1a99..000000000000
--- a/pkgs/games/cutechess/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  wrapQtAppsHook,
-  qtbase,
-  lib,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "cutechess";
-  version = "1.4.0";
-
-  src = fetchFromGitHub {
-    owner = "cutechess";
-    repo = "cutechess";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-vhS3Eenxcq7D8E5WVON5C5hCTytcEVbYUeuCkfB0apA=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    qtbase
-  ];
-
-  postInstall = ''
-    install -Dm555 cutechess{,-cli} -t $out/bin/
-    install -Dm444 libcutechess.a -t $out/lib/
-    install -Dm444 $src/docs/cutechess-cli.6 -t $out/share/man/man6/
-    install -Dm444 $src/docs/cutechess-engines.json.5 -t $out/share/man/man5/
-  '';
-
-  meta = with lib; {
-    description = "GUI, CLI, and library for playing chess";
-    homepage = "https://cutechess.com/";
-    license = licenses.gpl3Plus;
-    maintainers = [ ];
-    platforms = with platforms; (linux ++ windows);
-    mainProgram = "cutechess";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a1c7a5c4ce0..9f12a7f6e70e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13366,8 +13366,6 @@ with pkgs;
   curseofwar = callPackage ../games/curseofwar { SDL = null; };
   curseofwar-sdl = callPackage ../games/curseofwar { ncurses = null; };
 
-  cutechess = qt5.callPackage ../games/cutechess { };
-
   cutemaze = qt6Packages.callPackage ../games/cutemaze { };
 
   ddnet-server = ddnet.override { buildClient = false; };
