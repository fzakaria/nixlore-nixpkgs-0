From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mrrescue: move to by-name
Date: Wed, 01 Oct 2025 18:25:07 +0000
Message-ID: <447801.patch.959299e148b1@nixpkgs.nixlore.dev>
In-Reply-To: <447801@nixpkgs.nixlore.dev>
References: <447801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447801/commits/959299e148b1dfb78b4f50758e9be22864aa0e68
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/mr/mrrescue/package.nix | 82 ++++++++++++++++++++++++++++
 pkgs/games/mrrescue/default.nix      | 82 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 82 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/by-name/mr/mrrescue/package.nix
 delete mode 100644 pkgs/games/mrrescue/default.nix

diff --git a/pkgs/by-name/mr/mrrescue/package.nix b/pkgs/by-name/mr/mrrescue/package.nix
new file mode 100644
index 000000000000..68669ec75c11
--- /dev/null
+++ b/pkgs/by-name/mr/mrrescue/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  love,
+  lua,
+  makeWrapper,
+  makeDesktopItem,
+  strip-nondeterminism,
+  zip,
+}:
+
+let
+  pname = "mrrescue";
+  version = "1.02d-unstable-2018-08-18";
+
+  icon = fetchurl {
+    url = "http://tangramgames.dk/img/thumb/mrrescue.png";
+    sha256 = "1y5ahf0m01i1ch03axhvp2kqc6lc1yvh59zgvgxw4w7y3jryw20k";
+  };
+
+  desktopItem = makeDesktopItem {
+    name = "mrrescue";
+    exec = pname;
+    icon = icon;
+    comment = "Arcade-style fire fighting game";
+    desktopName = "Mr. Rescue";
+    genericName = "mrrescue";
+    categories = [ "Game" ];
+  };
+
+in
+
+stdenv.mkDerivation {
+  name = "${pname}-${version}";
+
+  src = fetchFromGitHub {
+    owner = "SimonLarsen";
+    repo = "mrrescue";
+    rev = "a5be73c60acb8d1be506f7b5e48e784492ba96ce";
+    hash = "sha256-UDfMgE7LyyXioURclA56Kx+bTrwMNDPR3evCRJ3reRM=";
+  };
+
+  nativeBuildInputs = [
+    lua
+    love
+    makeWrapper
+    strip-nondeterminism
+    zip
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    zip -9 -r mrrescue.love ./*
+    strip-nondeterminism --type zip mrrescue.love
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/games/lovegames
+
+    cp -v mrrescue.love $out/share/games/lovegames/${pname}.love
+
+    makeWrapper ${love}/bin/love $out/bin/${pname} --add-flags $out/share/games/lovegames/${pname}.love
+
+    chmod +x $out/bin/${pname}
+    mkdir -p $out/share/applications
+    ln -s ${desktopItem}/share/applications/* $out/share/applications/
+  '';
+
+  meta = with lib; {
+    description = "Arcade-style fire fighting game";
+    mainProgram = "mrrescue";
+    maintainers = [ ];
+    platforms = platforms.linux;
+    license = licenses.zlib;
+    downloadPage = "http://tangramgames.dk/games/mrrescue";
+  };
+
+}
diff --git a/pkgs/games/mrrescue/default.nix b/pkgs/games/mrrescue/default.nix
deleted file mode 100644
index 68669ec75c11..000000000000
--- a/pkgs/games/mrrescue/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchurl,
-  love,
-  lua,
-  makeWrapper,
-  makeDesktopItem,
-  strip-nondeterminism,
-  zip,
-}:
-
-let
-  pname = "mrrescue";
-  version = "1.02d-unstable-2018-08-18";
-
-  icon = fetchurl {
-    url = "http://tangramgames.dk/img/thumb/mrrescue.png";
-    sha256 = "1y5ahf0m01i1ch03axhvp2kqc6lc1yvh59zgvgxw4w7y3jryw20k";
-  };
-
-  desktopItem = makeDesktopItem {
-    name = "mrrescue";
-    exec = pname;
-    icon = icon;
-    comment = "Arcade-style fire fighting game";
-    desktopName = "Mr. Rescue";
-    genericName = "mrrescue";
-    categories = [ "Game" ];
-  };
-
-in
-
-stdenv.mkDerivation {
-  name = "${pname}-${version}";
-
-  src = fetchFromGitHub {
-    owner = "SimonLarsen";
-    repo = "mrrescue";
-    rev = "a5be73c60acb8d1be506f7b5e48e784492ba96ce";
-    hash = "sha256-UDfMgE7LyyXioURclA56Kx+bTrwMNDPR3evCRJ3reRM=";
-  };
-
-  nativeBuildInputs = [
-    lua
-    love
-    makeWrapper
-    strip-nondeterminism
-    zip
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-    zip -9 -r mrrescue.love ./*
-    strip-nondeterminism --type zip mrrescue.love
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/share/games/lovegames
-
-    cp -v mrrescue.love $out/share/games/lovegames/${pname}.love
-
-    makeWrapper ${love}/bin/love $out/bin/${pname} --add-flags $out/share/games/lovegames/${pname}.love
-
-    chmod +x $out/bin/${pname}
-    mkdir -p $out/share/applications
-    ln -s ${desktopItem}/share/applications/* $out/share/applications/
-  '';
-
-  meta = with lib; {
-    description = "Arcade-style fire fighting game";
-    mainProgram = "mrrescue";
-    maintainers = [ ];
-    platforms = platforms.linux;
-    license = licenses.zlib;
-    downloadPage = "http://tangramgames.dk/games/mrrescue";
-  };
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84944d268c0d..591a06ad692e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13729,8 +13729,6 @@ with pkgs;
   luanti-client = luanti.override { buildServer = false; };
   luanti-server = luanti.override { buildClient = false; };
 
-  mrrescue = callPackage ../games/mrrescue { };
-
   mudlet = libsForQt5.callPackage ../games/mudlet {
     lua = lua5_1;
   };
