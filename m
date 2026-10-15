From: "Simpaqt" <simpa@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haven-desktop: init at 1.7.0
Date: Thu, 15 Oct 2026 20:53:01 +0000
Message-ID: <574599.patch.54d12da5c7fc@nixpkgs.nixlore.dev>
In-Reply-To: <574599@nixpkgs.nixlore.dev>
References: <574599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574599/commits/54d12da5c7fc14fd303655a178d7067555556da3
X-GitHub-Login: Simpaqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Desktop client for the Haven private chat server, built from source against nixpkgs' Electron.
---
 pkgs/by-name/ha/haven-desktop/package.nix | 96 +++++++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/ha/haven-desktop/package.nix

diff --git a/pkgs/by-name/ha/haven-desktop/package.nix b/pkgs/by-name/ha/haven-desktop/package.nix
new file mode 100644
index 000000000000..a85d7c4f085c
--- /dev/null
+++ b/pkgs/by-name/ha/haven-desktop/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  electron,
+  makeWrapper,
+  python3,
+  pkg-config,
+  copyDesktopItems,
+  makeDesktopItem,
+  nix-update-script,
+  libpulseaudio,
+  libx11,
+  libxtst,
+  libxt,
+  libxrandr,
+}:
+
+buildNpmPackage rec {
+  pname = "haven-desktop";
+  version = "1.7.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ancsemi";
+    repo = "Haven-Desktop";
+    tag = "v${version}";
+    hash = "sha256-OzBYyyeiD/4hzSfWk5ZrriIFe8W+0kdX8lJefBC3jy8=";
+  };
+
+  npmDepsHash = "sha256-UTqIoMc0hkv6Ost+TLPWFKXZ1dcmev4ARYZBsoZlGvM=";
+  npmFlags = [ "--ignore-scripts" ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    python3
+    pkg-config
+    copyDesktopItems
+  ];
+  buildInputs = [ libpulseaudio ];
+
+  buildPhase = ''
+    runHook preBuild
+    node node_modules/node-gyp/bin/node-gyp.js rebuild \
+      --directory=native --nodedir=${electron.headers}
+    npm prune --omit=dev --ignore-scripts
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/haven-desktop
+    cp -r . $out/share/haven-desktop/app
+
+    makeWrapper ${lib.getExe electron} $out/bin/haven-desktop \
+      --add-flags $out/share/haven-desktop/app \
+      --add-flags "--ozone-platform-hint=auto" \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          libx11
+          libxtst
+          libxt
+          libxrandr
+        ]
+      }
+
+    install -Dm444 assets/icon.png $out/share/icons/hicolor/512x512/apps/haven-desktop.png
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "haven-desktop";
+      desktopName = "Haven";
+      exec = "haven-desktop %U";
+      icon = "haven-desktop";
+      categories = [
+        "Network"
+        "Chat"
+      ];
+    })
+  ];
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Desktop client for the Haven private chat server";
+    homepage = "https://haven-app.com/";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "haven-desktop";
+    maintainers = with lib.maintainers; [ Simpaqt ];
+    platforms = lib.platforms.linux;
+  };
+}
