From: "HoneySlatt" <SavaneFofana@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] steam-metadata-editor: init at unstable-2025-03-07
Date: Sat, 07 Mar 2026 18:24:36 +0000
Message-ID: <497662.patch.1e63fba644a2@nixpkgs.nixlore.dev>
In-Reply-To: <497662@nixpkgs.nixlore.dev>
References: <497662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497662/commits/1e63fba644a2a154e2a3ca25df0f82ef8a367a02
X-GitHub-Login: HoneySlatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 .../st/steam-metadata-editor/package.nix      | 63 +++++++++++++++++++
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/st/steam-metadata-editor/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3afb70d5de9b..738cfc917708 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10733,6 +10733,11 @@
     githubId = 902012;
     name = "Monson Shao";
   };
+  honeyslatt = {
+  email = "SavaneFofana@proton.me";
+  github = "HoneySlatt";
+  githubId = 170786304;
+};
   hongchangwu = {
     email = "wuhc85@gmail.com";
     github = "hongchangwu";
@@ -20176,6 +20181,7 @@
     githubId = 357005;
     name = "Marco Orovecchia";
   };
+nvim maintainers/maintainer-list.nix
   orthros = {
     github = "orthros";
     githubId = 7820716;
diff --git a/pkgs/by-name/st/steam-metadata-editor/package.nix b/pkgs/by-name/st/steam-metadata-editor/package.nix
new file mode 100644
index 000000000000..9e6cd2bd5c7e
--- /dev/null
+++ b/pkgs/by-name/st/steam-metadata-editor/package.nix
@@ -0,0 +1,63 @@
+{ lib
+, stdenv
+, python3
+, fetchFromGitHub
+, makeWrapper
+, copyDesktopItems
+, makeDesktopItem
+}:
+
+let
+  python = python3.withPackages (ps: [ ps.tkinter ]);
+in
+stdenv.mkDerivation rec {
+  pname = "steam-metadata-editor";
+  version = "unstable-2025-03-07";
+
+  src = fetchFromGitHub {
+    owner = "tralph3";
+    repo = "Steam-Metadata-Editor";
+    rev = "5c6ec345417c48160ea9798d97643c6f0e82ba7d";
+    hash = "sha256-+80NYqzTjWA7JZxHx0N1R96/B/XKtvnILhJ06JMwcX4=";
+  };
+
+  nativeBuildInputs = [ makeWrapper copyDesktopItems ];
+  buildInputs = [ python ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/steam-metadata-editor
+    cp -r src/* $out/lib/steam-metadata-editor/
+
+    makeWrapper ${python}/bin/python3 $out/bin/steam-metadata-editor \
+      --add-flags "$out/lib/steam-metadata-editor/main.py"
+
+    install -Dm644 steam-metadata-editor.png \
+      $out/share/pixmaps/steam-metadata-editor.png
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "steam-metadata-editor";
+      exec = "steam-metadata-editor";
+      icon = "steam-metadata-editor";
+      desktopName = "Steam Metadata Editor";
+      comment = "Edit the metadata of your Steam apps";
+      categories = [ "Utility" ];
+    })
+  ];
+
+  meta = with lib; {
+    description = "GUI to edit the metadata of Steam apps locally";
+    homepage = "https://github.com/tralph3/Steam-Metadata-Editor";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ honeyslatt ];
+    platforms = platforms.linux;
+    mainProgram = "steam-metadata-editor";
+  };
+}
