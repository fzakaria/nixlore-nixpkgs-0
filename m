From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duckmarines: migrate to by-name
Date: Thu, 13 Nov 2025 16:25:06 +0000
Message-ID: <461297.patch.b9b1dcaa62d1@nixpkgs.nixlore.dev>
In-Reply-To: <461297@nixpkgs.nixlore.dev>
References: <461297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461297/commits/b9b1dcaa62d1b027a65f8c5137b3f29946df0724
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckmarines/package.nix | 65 +++++++++++++++++++++++++
 pkgs/games/duckmarines/default.nix      | 65 -------------------------
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 65 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/du/duckmarines/package.nix
 delete mode 100644 pkgs/games/duckmarines/default.nix

diff --git a/pkgs/by-name/du/duckmarines/package.nix b/pkgs/by-name/du/duckmarines/package.nix
new file mode 100644
index 000000000000..25ba1849dea3
--- /dev/null
+++ b/pkgs/by-name/du/duckmarines/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  love_0_10,
+  lua,
+  makeWrapper,
+  makeDesktopItem,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "duckmarines";
+  version = "1.0c";
+
+  icon = fetchurl {
+    url = "http://tangramgames.dk/img/thumb/duckmarines.png";
+    sha256 = "07ypbwqcgqc5f117yxy9icix76wlybp1cmykc8f3ivdps66hl0k5";
+  };
+
+  desktopItem = makeDesktopItem {
+    name = "duckmarines";
+    exec = "duckmarines";
+    icon = icon;
+    comment = "Duck-themed action puzzle video game";
+    desktopName = "Duck Marines";
+    genericName = "duckmarines";
+    categories = [ "Game" ];
+  };
+
+  src = fetchurl {
+    url = "https://github.com/SimonLarsen/duckmarines/releases/download/v${version}/duckmarines-1.0c.love";
+    sha256 = "1rvgpkvi4h9zhc4fwb4knhsa789yjcx4a14fi4vqfdyybhvg5sh9";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [
+    lua
+    love_0_10
+  ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/games/lovegames
+
+    cp -v ${src} $out/share/games/lovegames/duckmarines.love
+
+    makeWrapper ${love_0_10}/bin/love $out/bin/duckmarines --add-flags $out/share/games/lovegames/duckmarines.love
+
+    chmod +x $out/bin/duckmarines
+    mkdir -p $out/share/applications
+    ln -s ${desktopItem}/share/applications/* $out/share/applications/
+  '';
+
+  meta = with lib; {
+    description = "Duck-themed action puzzle video game";
+    maintainers = with maintainers; [ leenaars ];
+    platforms = platforms.linux;
+    hydraPlatforms = [ ];
+    license = licenses.free;
+    downloadPage = "http://tangramgames.dk/games/duckmarines";
+  };
+
+}
diff --git a/pkgs/games/duckmarines/default.nix b/pkgs/games/duckmarines/default.nix
deleted file mode 100644
index 5513731e2283..000000000000
--- a/pkgs/games/duckmarines/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  love,
-  lua,
-  makeWrapper,
-  makeDesktopItem,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "duckmarines";
-  version = "1.0c";
-
-  icon = fetchurl {
-    url = "http://tangramgames.dk/img/thumb/duckmarines.png";
-    sha256 = "07ypbwqcgqc5f117yxy9icix76wlybp1cmykc8f3ivdps66hl0k5";
-  };
-
-  desktopItem = makeDesktopItem {
-    name = "duckmarines";
-    exec = "duckmarines";
-    icon = icon;
-    comment = "Duck-themed action puzzle video game";
-    desktopName = "Duck Marines";
-    genericName = "duckmarines";
-    categories = [ "Game" ];
-  };
-
-  src = fetchurl {
-    url = "https://github.com/SimonLarsen/duckmarines/releases/download/v${version}/duckmarines-1.0c.love";
-    sha256 = "1rvgpkvi4h9zhc4fwb4knhsa789yjcx4a14fi4vqfdyybhvg5sh9";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [
-    lua
-    love
-  ];
-
-  dontUnpack = true;
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/share/games/lovegames
-
-    cp -v ${src} $out/share/games/lovegames/duckmarines.love
-
-    makeWrapper ${love}/bin/love $out/bin/duckmarines --add-flags $out/share/games/lovegames/duckmarines.love
-
-    chmod +x $out/bin/duckmarines
-    mkdir -p $out/share/applications
-    ln -s ${desktopItem}/share/applications/* $out/share/applications/
-  '';
-
-  meta = with lib; {
-    description = "Duck-themed action puzzle video game";
-    maintainers = with maintainers; [ leenaars ];
-    platforms = platforms.linux;
-    hydraPlatforms = [ ];
-    license = licenses.free;
-    downloadPage = "http://tangramgames.dk/games/duckmarines";
-  };
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0cf76772b6b0..d29133f7405d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12967,8 +12967,6 @@ with pkgs;
 
   ddnet-server = ddnet.override { buildClient = false; };
 
-  duckmarines = callPackage ../games/duckmarines { love = love_0_10; };
-
   dwarf-fortress-packages = recurseIntoAttrs (callPackage ../games/dwarf-fortress { });
 
   inherit (dwarf-fortress-packages) dwarf-fortress dwarf-fortress-full dwarf-therapist;
