From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] orthorobot: move to by-name
Date: Mon, 29 Sep 2025 16:45:11 +0000
Message-ID: <447230.patch.c3f5f7c572c9@nixpkgs.nixlore.dev>
In-Reply-To: <447230@nixpkgs.nixlore.dev>
References: <447230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447230/commits/c3f5f7c572c9e1a46b16a9773b25e276d36c4e6e
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/or/orthorobot/package.nix | 78 ++++++++++++++++++++++++++
 pkgs/games/orthorobot/default.nix      | 78 --------------------------
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 78 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/by-name/or/orthorobot/package.nix
 delete mode 100644 pkgs/games/orthorobot/default.nix

diff --git a/pkgs/by-name/or/orthorobot/package.nix b/pkgs/by-name/or/orthorobot/package.nix
new file mode 100644
index 000000000000..b53889159959
--- /dev/null
+++ b/pkgs/by-name/or/orthorobot/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  copyDesktopItems,
+  fetchFromGitHub,
+  fetchpatch,
+  fetchurl,
+  love,
+  makeDesktopItem,
+  makeWrapper,
+  stdenv,
+  strip-nondeterminism,
+  zip,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "orthorobot";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "Stabyourself";
+    repo = "orthorobot";
+    rev = "v${version}";
+    sha256 = "1ca6hvd890kxmamsmsfiqzw15ngsvb4lkihjb6kabgmss61a6s5p";
+  };
+
+  icon = fetchurl {
+    url = "https://stabyourself.net/images/screenshots/orthorobot-5.png";
+    sha256 = "13fa4divdqz4vpdij1lcs5kf6w2c4jm3cc9q6bz5h7lkng31jzi6";
+  };
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "orthorobot";
+      exec = "orthorobot";
+      icon = icon;
+      comment = "Robot game";
+      desktopName = "Orthorobot";
+      genericName = "orthorobot";
+      categories = [ "Game" ];
+    })
+  ];
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+    strip-nondeterminism
+    zip
+  ];
+
+  patches = [
+    # support for love11
+    # https://github.com/Stabyourself/orthorobot/pull/3
+    (fetchpatch {
+      name = "Stabyourself-orthorobot-pull-3.patch";
+      url = "https://github.com/Stabyourself/orthorobot/compare/48f07423950b29a94b04aefe268f2f951f55b62e...05856ba7dbf1bb86d0f16a5f511d8ee9f2176015.patch";
+      sha256 = "sha256-WHHP6QM7R5eEkVF+J2pGNnds/OKRIRXyon85wjd3GXI=";
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    zip -9 -r orthorobot.love ./*
+    strip-nondeterminism --type zip orthorobot.love
+    install -Dm444 -t $out/share/games/lovegames/ orthorobot.love
+    makeWrapper ${love}/bin/love $out/bin/orthorobot \
+                --add-flags $out/share/games/lovegames/orthorobot.love
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Recharge the robot";
+    mainProgram = "orthorobot";
+    maintainers = with maintainers; [ leenaars ];
+    platforms = platforms.linux;
+    license = licenses.free;
+    downloadPage = "https://stabyourself.net/orthorobot/";
+  };
+}
diff --git a/pkgs/games/orthorobot/default.nix b/pkgs/games/orthorobot/default.nix
deleted file mode 100644
index b53889159959..000000000000
--- a/pkgs/games/orthorobot/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  copyDesktopItems,
-  fetchFromGitHub,
-  fetchpatch,
-  fetchurl,
-  love,
-  makeDesktopItem,
-  makeWrapper,
-  stdenv,
-  strip-nondeterminism,
-  zip,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "orthorobot";
-  version = "1.1.1";
-
-  src = fetchFromGitHub {
-    owner = "Stabyourself";
-    repo = "orthorobot";
-    rev = "v${version}";
-    sha256 = "1ca6hvd890kxmamsmsfiqzw15ngsvb4lkihjb6kabgmss61a6s5p";
-  };
-
-  icon = fetchurl {
-    url = "https://stabyourself.net/images/screenshots/orthorobot-5.png";
-    sha256 = "13fa4divdqz4vpdij1lcs5kf6w2c4jm3cc9q6bz5h7lkng31jzi6";
-  };
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "orthorobot";
-      exec = "orthorobot";
-      icon = icon;
-      comment = "Robot game";
-      desktopName = "Orthorobot";
-      genericName = "orthorobot";
-      categories = [ "Game" ];
-    })
-  ];
-
-  nativeBuildInputs = [
-    copyDesktopItems
-    makeWrapper
-    strip-nondeterminism
-    zip
-  ];
-
-  patches = [
-    # support for love11
-    # https://github.com/Stabyourself/orthorobot/pull/3
-    (fetchpatch {
-      name = "Stabyourself-orthorobot-pull-3.patch";
-      url = "https://github.com/Stabyourself/orthorobot/compare/48f07423950b29a94b04aefe268f2f951f55b62e...05856ba7dbf1bb86d0f16a5f511d8ee9f2176015.patch";
-      sha256 = "sha256-WHHP6QM7R5eEkVF+J2pGNnds/OKRIRXyon85wjd3GXI=";
-    })
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    zip -9 -r orthorobot.love ./*
-    strip-nondeterminism --type zip orthorobot.love
-    install -Dm444 -t $out/share/games/lovegames/ orthorobot.love
-    makeWrapper ${love}/bin/love $out/bin/orthorobot \
-                --add-flags $out/share/games/lovegames/orthorobot.love
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Recharge the robot";
-    mainProgram = "orthorobot";
-    maintainers = with maintainers; [ leenaars ];
-    platforms = platforms.linux;
-    license = licenses.free;
-    downloadPage = "https://stabyourself.net/orthorobot/";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 281d3c80ad07..342be354c3cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13774,8 +13774,6 @@ with pkgs;
     stdenv = gccStdenv;
   };
 
-  orthorobot = callPackage ../games/orthorobot { love = love_0_10; };
-
   papermcServers = callPackages ../games/papermc { };
 
   papermc = papermcServers.papermc;
