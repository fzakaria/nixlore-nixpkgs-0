From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] _90secondportraits: move to by-name
Date: Wed, 01 Oct 2025 17:30:11 +0000
Message-ID: <447789.patch.4bd61445bead@nixpkgs.nixlore.dev>
In-Reply-To: <447789@nixpkgs.nixlore.dev>
References: <447789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447789/commits/4bd61445beadeeed594107c73c3830ef604e340b
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 .../by-name/_9/_90secondportraits/package.nix | 93 +++++++++++++++++++
 pkgs/games/90secondportraits/default.nix      | 93 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 93 insertions(+), 95 deletions(-)
 create mode 100644 pkgs/by-name/_9/_90secondportraits/package.nix
 delete mode 100644 pkgs/games/90secondportraits/default.nix

diff --git a/pkgs/by-name/_9/_90secondportraits/package.nix b/pkgs/by-name/_9/_90secondportraits/package.nix
new file mode 100644
index 000000000000..9226da55f699
--- /dev/null
+++ b/pkgs/by-name/_9/_90secondportraits/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  fetchpatch2,
+  love,
+  makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+  strip-nondeterminism,
+  zip,
+}:
+
+let
+  pname = "90secondportraits";
+
+  icon = fetchurl {
+    url = "http://tangramgames.dk/img/thumb/90secondportraits.png";
+    sha256 = "13k6cq8s7jw77j81xfa5ri41445m778q6iqbfplhwdpja03c6faw";
+  };
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "90secondportraits";
+      exec = pname;
+      icon = icon;
+      comment = "A silly speed painting game";
+      desktopName = "90 Second Portraits";
+      genericName = "90secondportraits";
+      categories = [ "Game" ];
+    })
+  ];
+
+in
+stdenv.mkDerivation rec {
+  inherit pname desktopItems;
+  version = "1.01b";
+
+  src = fetchFromGitHub {
+    owner = "SimonLarsen";
+    repo = "90-Second-Portraits";
+    tag = version;
+    hash = "sha256-xxgB8Aw7QTK9lPus7Q4E7iP2/rRfCwwiYbk5NqzujHI=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    (fetchpatch2 {
+      # Love 11 support
+      url = "https://github.com/SimonLarsen/90-Second-Portraits/commit/0ae7ba046f14cef9857fd6c05d9072455097441f.patch?full_index=true";
+      hash = "sha256-/C4gqzwHQqZCuTA/m6WX8mvTxmLxOcHRItVLA3bty3Y=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+    strip-nondeterminism
+    zip
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    zip -9 -r 90secondportraits.love ./*
+    strip-nondeterminism --type zip 90secondportraits.love
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm444 90secondportraits.love $out/share/games/lovegames/90secondportraits.love
+    makeWrapper ${love}/bin/love $out/bin/90secondportraits \
+      --add-flags $out/share/games/lovegames/90secondportraits.love
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Silly speed painting game";
+    mainProgram = "90secondportraits";
+    maintainers = with maintainers; [ leenaars ];
+    platforms = platforms.linux;
+    license = with licenses; [
+      zlib
+      cc-by-sa-40
+      cc-by-sa-30 # vendored
+      x11
+      mit
+    ];
+    downloadPage = "http://tangramgames.dk/games/90secondportraits";
+  };
+
+}
diff --git a/pkgs/games/90secondportraits/default.nix b/pkgs/games/90secondportraits/default.nix
deleted file mode 100644
index 9226da55f699..000000000000
--- a/pkgs/games/90secondportraits/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchurl,
-  fetchpatch2,
-  love,
-  makeWrapper,
-  makeDesktopItem,
-  copyDesktopItems,
-  strip-nondeterminism,
-  zip,
-}:
-
-let
-  pname = "90secondportraits";
-
-  icon = fetchurl {
-    url = "http://tangramgames.dk/img/thumb/90secondportraits.png";
-    sha256 = "13k6cq8s7jw77j81xfa5ri41445m778q6iqbfplhwdpja03c6faw";
-  };
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "90secondportraits";
-      exec = pname;
-      icon = icon;
-      comment = "A silly speed painting game";
-      desktopName = "90 Second Portraits";
-      genericName = "90secondportraits";
-      categories = [ "Game" ];
-    })
-  ];
-
-in
-stdenv.mkDerivation rec {
-  inherit pname desktopItems;
-  version = "1.01b";
-
-  src = fetchFromGitHub {
-    owner = "SimonLarsen";
-    repo = "90-Second-Portraits";
-    tag = version;
-    hash = "sha256-xxgB8Aw7QTK9lPus7Q4E7iP2/rRfCwwiYbk5NqzujHI=";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    (fetchpatch2 {
-      # Love 11 support
-      url = "https://github.com/SimonLarsen/90-Second-Portraits/commit/0ae7ba046f14cef9857fd6c05d9072455097441f.patch?full_index=true";
-      hash = "sha256-/C4gqzwHQqZCuTA/m6WX8mvTxmLxOcHRItVLA3bty3Y=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    makeWrapper
-    copyDesktopItems
-    strip-nondeterminism
-    zip
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-    zip -9 -r 90secondportraits.love ./*
-    strip-nondeterminism --type zip 90secondportraits.love
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm444 90secondportraits.love $out/share/games/lovegames/90secondportraits.love
-    makeWrapper ${love}/bin/love $out/bin/90secondportraits \
-      --add-flags $out/share/games/lovegames/90secondportraits.love
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Silly speed painting game";
-    mainProgram = "90secondportraits";
-    maintainers = with maintainers; [ leenaars ];
-    platforms = platforms.linux;
-    license = with licenses; [
-      zlib
-      cc-by-sa-40
-      cc-by-sa-30 # vendored
-      x11
-      mit
-    ];
-    downloadPage = "http://tangramgames.dk/games/90secondportraits";
-  };
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e1d8483a4f92..02f066cad990 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13461,8 +13461,6 @@ with pkgs;
 
   ### GAMES
 
-  _90secondportraits = callPackage ../games/90secondportraits { };
-
   inherit (callPackages ../games/fteqw { })
     fteqw
     fteqw-dedicated
