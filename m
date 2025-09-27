From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librevna: init at 1.6.5
Date: Sat, 27 Sep 2025 12:56:06 +0000
Message-ID: <446590.c3341687960@nixpkgs.nixlore.dev>
In-Reply-To: <446590@nixpkgs.nixlore.dev>
References: <446590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446590#issuecomment-3341687960
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't need explicit `buildPhase`:
```diff
diff --git i/pkgs/by-name/li/librevna/package.nix w/pkgs/by-name/li/librevna/package.nix
index a0f78c254d59..a95d23ac8b66 100644
--- i/pkgs/by-name/li/librevna/package.nix
+++ w/pkgs/by-name/li/librevna/package.nix
@@ -20,7 +20,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-3iQO4iUhRJWFqqrMMKXslPm8wtl+WaEa9HTrv5bKHJ4=";
   };

-  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
+  sourceRoot = "${finalAttrs.src.name}/Software/PC_Application/LibreVNA-GUI";
+
+  nativeBuildInputs = [
+    qt6.qmake
+    qt6.wrapQtAppsHook
+  ];

   buildInputs = [
     qt6.qtbase
@@ -36,14 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     export QT_SELECT=qt6
   '';

-  buildPhase = ''
-    runHook preBuild
-    cd Software/PC_Application/LibreVNA-GUI
-    qmake LibreVNA-GUI.pro
-    make -j $NIX_BUILD_CORES
-    runHook postBuild
-  '';
-
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
```
