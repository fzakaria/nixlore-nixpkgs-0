From: "Friendliness" <friendliness@friendliness.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] elegoo-slicer: init at 1.5.3.5
Date: Tue, 08 Sep 2026 18:19:38 +0000
Message-ID: <561357.patch.167e188df803@nixpkgs.nixlore.dev>
In-Reply-To: <561357@nixpkgs.nixlore.dev>
References: <561357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561357/commits/167e188df8032b897a6bb24735c6ff921f1d6367
X-GitHub-Login: Friendliness
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elegoo-slicer/package.nix | 79 ++++++++++++-----------
 1 file changed, 41 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/el/elegoo-slicer/package.nix b/pkgs/by-name/el/elegoo-slicer/package.nix
index 357284cb9fe7..974686f73b29 100644
--- a/pkgs/by-name/el/elegoo-slicer/package.nix
+++ b/pkgs/by-name/el/elegoo-slicer/package.nix
@@ -4,41 +4,44 @@
   fetchurl,
 }:
 
-let
-  pname = "elegoo-slicer";
-  version = "1.5.3.5";
-
-  src = fetchurl {
-    url = "https://github.com/elegooofficial/ElegooSlicer/releases/download/v${version}/ElegooSlicer_Linux_V${version}.AppImage";
-    hash = "sha256-ezs/CODQ1Ru0cshYZdG+mwwoOFQj2rocsMOyJdAQGvw=";
-  };
-
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
-  extraPkgs = pkgs: [
-    pkgs.webkitgtk_4_1
-    pkgs.libsoup_3
-  ];
-
-  extraInstallCommands = ''
-    install -Dm444 ${appimageContents}/com.orcaslicer.ElegooSlicer.desktop \
-      "$out/share/applications/com.orcaslicer.ElegooSlicer.desktop"
-
-    install -Dm444 ${appimageContents}/ElegooSlicer.png \
-      "$out/share/icons/hicolor/256x256/apps/ElegooSlicer.png"
-
-    substituteInPlace "$out/share/applications/com.orcaslicer.ElegooSlicer.desktop" --replace-fail "Exec=AppRun %F" "Exec=$out/bin/elegoo-slicer %F" --replace-fail "X-KDE-RunOnDiscreteGpu=true" ""
-  '';
-
-  meta = {
-    description = "Open-source slicer compatible with most FDM printers";
-    homepage = "https://github.com/elegooofficial/ElegooSlicer";
-    license = lib.licenses.agpl3Only;
-    mainProgram = "elegoo-slicer";
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ friendliness ];
-  };
-}
+appimageTools.wrapType2 (
+  finalAttrs:
+  let
+    appimageContents = appimageTools.extract {
+      inherit (finalAttrs) pname version src;
+    };
+  in
+  {
+    pname = "elegoo-slicer";
+    version = "1.5.3.5";
+
+    src = fetchurl {
+      url = "https://github.com/elegooofficial/ElegooSlicer/releases/download/v${finalAttrs.version}/ElegooSlicer_Linux_V${finalAttrs.version}.AppImage";
+      hash = "sha256-ezs/CODQ1Ru0cshYZdG+mwwoOFQj2rocsMOyJdAQGvw=";
+    };
+
+    extraPkgs = pkgs: [
+      pkgs.webkitgtk_4_1
+      pkgs.libsoup_3
+    ];
+
+    extraInstallCommands = ''
+      install -Dm444 ${appimageContents}/com.orcaslicer.ElegooSlicer.desktop \
+        "$out/share/applications/com.orcaslicer.ElegooSlicer.desktop"
+
+      install -Dm444 ${appimageContents}/ElegooSlicer.png \
+        "$out/share/icons/hicolor/256x256/apps/ElegooSlicer.png"
+
+      substituteInPlace "$out/share/applications/com.orcaslicer.ElegooSlicer.desktop" --replace-fail "Exec=AppRun %F" "Exec=$out/bin/elegoo-slicer %F" --replace-fail "X-KDE-RunOnDiscreteGpu=true" ""
+    '';
+
+    meta = {
+      description = "Open-source slicer compatible with most FDM printers";
+      homepage = "https://github.com/elegooofficial/ElegooSlicer";
+      license = lib.licenses.agpl3Only;
+      mainProgram = "elegoo-slicer";
+      platforms = lib.platforms.linux;
+      maintainers = with lib.maintainers; [ friendliness ];
+    };
+  }
+)
