From: "raducu427" <marius-catalin.raducan@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] sweet-kde: init at 1.0.0
Date: Tue, 18 Aug 2026 21:51:25 +0000
Message-ID: <554080.patch.7c61a31efb8c@nixpkgs.nixlore.dev>
In-Reply-To: <554080@nixpkgs.nixlore.dev>
References: <554080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554080/commits/7c61a31efb8c619abf8dc8562599eda6b3e6c379
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/sweet-kde/package.nix | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/sk/sweet-kde/package.nix b/pkgs/by-name/sk/sweet-kde/package.nix
index bc3456b44c7f..4cddca9f6163 100644
--- a/pkgs/by-name/sk/sweet-kde/package.nix
+++ b/pkgs/by-name/sk/sweet-kde/package.nix
@@ -17,23 +17,9 @@ strictDeps = true;
     hash = "sha256-rGDXRZiIddn2t8mVQNdwpe/loe+9IIe++E7BGu42AKA=";
   };
 
-  buildPhase = ''
-    runHook preBuild
-    mkdir -p plasma/desktoptheme/Sweet
-    mv dialogs plasma/desktoptheme/Sweet/dialogs
-    mv icons plasma/desktoptheme/Sweet/icons
-    mv preview plasma/desktoptheme/Sweet/preview
-    mv widgets plasma/desktoptheme/Sweet/widgets
-    mv colors plasma/desktoptheme/Sweet/colors
-    mv metadata.desktop plasma/desktoptheme/Sweet/metadata.desktop
-    runHook postBuild
-  '';
-
   installPhase = ''
-    runHook preInstall
-    install -d $out/share
-    cp -r plasma $out/share
-    runHook postInstall
+    mkdir -p "$out/share/plasma/desktoptheme/Sweet"
+    cp -rd dialogs icons preview widgets colors metadata.desktop -t "$out/share/plasma/desktoptheme/Sweet"
   '';
 
   passthru.updateScript = gitUpdater { };
