From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeciv21: init at 3.2-dev.4
Date: Mon, 02 Nov 2026 22:38:28 +0000
Message-ID: <542738.r5744429825@nixpkgs.nixlore.dev>
In-Reply-To: <542738@nixpkgs.nixlore.dev>
References: <542738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542738#pullrequestreview-5744429825
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your contribution! Please apply this diff to your branch, which should resolve the gettext issue and bring it more in line with nixpkgs standards. The issue is strictDeps. I'd wager your local version doesn't have that in it. If you have questions on what these changes do, feel free to ask! I looked at upstream's flake.nix and build documentation a bit to concoct this.

``` diff
--- a/pkgs/by-name/fr/freeciv21/package.nix
+++ b/pkgs/by-name/fr/freeciv21/package.nix
@@ -5,64 +5,77 @@
   cmake,
   ninja,
   gettext,
-  readline,
   python3,
-  lua5_3,
+  python3Packages,
+  qt6,
+  kdePackages,
+  readline,
+  lua5_3_compat,
   sqlite,
   SDL2_mixer,
   libertinus,
-  qt6,
-  kdePackages,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freeciv21";
   version = "3.2-dev.4";
+
   src = fetchFromGitHub {
     owner = "longturn";
     repo = "freeciv21";
     tag = "v${finalAttrs.version}";
     hash = "sha256-6E6yW7boXotEPNm2VTtthqmGFl3taX/XA5OpL1+/3ZY=";
   };
+
+  # upstream updates this file only after tagging
+  postPatch = ''
+    sed -i "2c v${finalAttrs.version}" cmake/AutoRevision.txt
+  '';
+
   strictDeps = true;
   __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     ninja
+    gettext
     python3
+    python3Packages.sphinx
+    python3Packages.sphinx-rtd-theme
     qt6.wrapQtAppsHook
   ];
+
   buildInputs = [
-    gettext
     readline
-    lua5_3
+    lua5_3_compat
     sqlite
     SDL2_mixer
-    libertinus
     qt6.qtbase
     qt6.qtsvg
     qt6.qtmultimedia
     kdePackages.karchive
   ];
-  configurePhase = ''
-    runHook preConfigure
-    cmake -B build -G Ninja \
-      -DCMAKE_BUILD_TYPE=Release \
-      -DFREECIV_DOWNLOAD_FONTS=0 \
-      -DCMAKE_INSTALL_PREFIX=$out
-    runHook postConfigure
-  '';
-  buildPhase = ''
-    runHook preBuild
-    cmake --build build
-    runHook postBuild
-  '';
-  installPhase = ''
-    runHook preInstall
-    cmake --install build
+
+  cmakeFlags = [
+    (lib.cmakeBool "FREECIV_DOWNLOAD_FONTS" false)
+  ];
+
+  doCheck = true;
+
+  postInstall = ''
     ln -s ${libertinus}/share/fonts $out/share
-    runHook postInstall
   '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/freeciv21-server";
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=unstable" ];
+  };
+
   meta = {
     description = "Empire-building strategy game";
     longDescription = ''
@@ -79,6 +92,7 @@
       online community.
     '';
     homepage = "https://github.com/longturn/freeciv21";
+    changelog = "https://github.com/longturn/freeciv21/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ jeltsch ];
     mainProgram = "freeciv21-client";

```
