From: "Zax71" <67716263+zax71@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sacnview: init at v3.0.0-beta.2
Date: Mon, 16 Feb 2026 16:26:49 +0000
Message-ID: <491093.patch.71c383a146a6@nixpkgs.nixlore.dev>
In-Reply-To: <491093@nixpkgs.nixlore.dev>
References: <491093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491093/commits/71c383a146a67fc921f8a4cf2f9f0266029cd590
X-GitHub-Login: zax71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sacnview/package.nix | 65 ++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/sa/sacnview/package.nix

diff --git a/pkgs/by-name/sa/sacnview/package.nix b/pkgs/by-name/sa/sacnview/package.nix
new file mode 100644
index 000000000000..5215d4392b32
--- /dev/null
+++ b/pkgs/by-name/sa/sacnview/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeDesktopItem,
+  cmake,
+  qt6,
+  libpcap,
+}:
+let
+  desktopItem = makeDesktopItem {
+    name = "sacnview";
+    desktopName = "sACNView";
+    icon = "sacnview";
+    comment = "A tool for monitoring and sending the Streaming ACN lighting control protocol used in theatres, TV studios and architectural systems.";
+    exec = "sACNView";
+    categories = [ "Network" ];
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "sacnview";
+  version = "v3.0.0-beta.2";
+
+  src = fetchFromGitHub {
+    owner = "docsteer";
+    repo = "sacnview";
+    rev = version;
+    hash = "sha256-ZHHfKtc30MA6d746bBTIAbdSudEEzSzNNNPe/eLDBjU=";
+    fetchSubmodules = true;
+    deepClone = true;
+  };
+
+  nativeBuildInputs = [
+    qt6.qtbase
+    cmake
+  ];
+
+  buildInputs = [
+    libpcap
+    qt6.qtmultimedia
+    qt6.qttools
+    qt6.wrapQtAppsHook
+  ];
+
+  # Copy binary, .desktop file and icon to $out
+  installPhase = ''
+    mkdir -p $out/bin
+    cp sACNView $out/bin
+    mkdir -p $out/share/applications
+    mkdir -p $out/share/icons/hicolor/128x128/apps/
+    cp ${desktopItem}/share/applications/sacnview.desktop $out/share/applications/sacnview.desktop
+    cp ${src}/res/Logo.png $out/share/icons/hicolor/128x128/apps/sacnview.png
+    runHook postInstall
+  '';
+
+  meta = src.meta // {
+    description = "A tool for monitoring and sending the Streaming ACN lighting control protocol used in theatres, TV studios and architectural systems.";
+    changelog = "https://github.com/docsteer/sacnview/releases/tag/${version}";
+    homepage = "https://sacnview.org/";
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ zax71 ];
+    platforms = lib.platforms.linux;
+    mainProgram = "sacnview";
+  };
+}
