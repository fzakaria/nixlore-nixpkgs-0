From: "Devan Carpenter" <git@dvn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] igs-client: init at 0-unstable-2025-07-14
Date: Wed, 06 Aug 2025 19:53:56 +0000
Message-ID: <431563.patch.eb35de5aa898@nixpkgs.nixlore.dev>
In-Reply-To: <431563@nixpkgs.nixlore.dev>
References: <431563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431563/commits/eb35de5aa89827b2437485d01274eb06e25d1f2e
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/igs-client/package.nix | 77 ++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/ig/igs-client/package.nix

diff --git a/pkgs/by-name/ig/igs-client/package.nix b/pkgs/by-name/ig/igs-client/package.nix
new file mode 100644
index 000000000000..96a66deeac97
--- /dev/null
+++ b/pkgs/by-name/ig/igs-client/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  electron,
+  copyDesktopItems,
+  makeDesktopItem,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "igs-client";
+  version = "0-unstable-2025-07-14";
+
+  src = fetchFromGitHub {
+    owner = "maksimKorzh";
+    repo = "igs-client";
+    rev = "95184ef254bca25ba0a91979bf4bc75662eb92bc";
+    hash = "sha256-etmNVa5v9WGJrZ/1/0YGsXYWeqrtOIlxQSgYpxoIVGA=";
+  };
+
+  npmDepsHash = "sha256-6nIisCHgbCNLAokFWNLORc7AviQrJ1wwvuLIN8jZ2GU=";
+
+  nativeBuildInputs = [
+    copyDesktopItems
+  ];
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/igs-client
+    cp -r ./* $out/share/igs-client
+
+    install -Dm644 $src/assets/pandanet.png $out/share/icons/hicolor/32x32/apps/igs-client.png
+
+    makeWrapper ${lib.getExe electron} $out/bin/igs-client \
+      --add-flags $out/share/igs-client \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --inherit-argv0
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "IGS-Client";
+      type = "Application";
+      desktopName = "IGS-Client";
+      genericName = "IGS-Client";
+      comment = "IGS Pandanet Go Client";
+      icon = "igs-client";
+      exec = "igs-client";
+      categories = [
+        "Game"
+        "BoardGame"
+      ];
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "IGS Pandanet Go Client GUI";
+    homepage = "https://github.com/maksimKorzh/igs-client";
+    license = lib.licenses.wtfpl; # See https://github.com/maksimKorzh/igs-client/issues/1#issuecomment-3166941873
+    maintainers = with lib.maintainers; [
+      dvn0
+    ];
+    mainProgram = "igs-client";
+  };
+})
