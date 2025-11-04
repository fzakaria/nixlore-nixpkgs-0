From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gfn-electron: remove as it's abandoned
Date: Tue, 04 Nov 2025 14:28:40 +0000
Message-ID: <458485.patch.0c32e0215b3f@nixpkgs.nixlore.dev>
In-Reply-To: <458485@nixpkgs.nixlore.dev>
References: <458485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458485/commits/0c32e0215b3f4f41910e835058cb12d352c36f0d
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gfn-electron/package.nix | 88 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 88 deletions(-)
 delete mode 100644 pkgs/by-name/gf/gfn-electron/package.nix

diff --git a/pkgs/by-name/gf/gfn-electron/package.nix b/pkgs/by-name/gf/gfn-electron/package.nix
deleted file mode 100644
index ccddb1b12b05..000000000000
--- a/pkgs/by-name/gf/gfn-electron/package.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-  electron_35,
-  nix-update-script,
-  makeBinaryWrapper,
-  python3,
-}:
-let
-  electron = electron_35;
-  version = "2.2.0";
-in
-buildNpmPackage {
-  pname = "gfn-electron";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "hmlendea";
-    repo = "gfn-electron";
-    tag = "v${version}";
-    hash = "sha256-DwrNCgBp0CD+HYXRMDsu0aKEKzG7k/tk7oATJc30DlE=";
-  };
-
-  npmDepsHash = "sha256-2v5qTTGhdG1EEK8v50LLYz5jE/36lBm1PKQl6HfqhCU=";
-
-  nativeBuildInputs = [
-    makeBinaryWrapper
-    # node_modules/node-gyp/gyp/pylib/gyp/input.py
-    #   from distutils.version import StrictVersion
-    # ModuleNotFoundError: No module named 'distutils'
-    (python3.withPackages (ps: with ps; [ setuptools ]))
-  ];
-
-  env.ELECTRON_SKIP_BINARY_DOWNLOAD = true;
-
-  # FIXME: Git dependency node_modules/register-scheme contains install scripts,
-  # but has no lockfile, which is something that will probably break.
-  forceGitDeps = true;
-
-  makeCacheWritable = true;
-
-  buildPhase = ''
-    runHook preBuild
-
-    # NOTE: Upstream explicitly opts to not build an ASAR as it would cause all
-    # text to disappear in the app.
-    npm exec electron-builder -- \
-      --dir \
-      -c.electronDist=${electron.dist} \
-      -c.electronVersion=${electron.version}
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cp -r dist/*-unpacked $out/dist
-
-    install -Dm644 com.github.hmlendea.geforcenow-electron.desktop -t $out/share/applications
-    install -Dm644 icon.png $out/share/icons/hicolor/512x512/apps/geforcenow-electron.png
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    makeWrapper $out/dist/geforcenow-electron $out/bin/geforcenow-electron \
-      --add-flags "--no-sandbox --disable-gpu-sandbox" \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-
-    substituteInPlace $out/share/applications/com.github.hmlendea.geforcenow-electron.desktop \
-      --replace-fail "/opt/geforcenow-electron/geforcenow-electron" "geforcenow-electron" \
-      --replace-fail "Icon=nvidia" "Icon=geforcenow-electron"
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Linux Desktop client for Nvidia's GeForce NOW game streaming service";
-    homepage = "https://github.com/hmlendea/gfn-electron";
-    license = with lib.licenses; [ gpl3Only ];
-    platforms = lib.intersectLists lib.platforms.linux electron.meta.platforms;
-    maintainers = with lib.maintainers; [ pluiedev ];
-    mainProgram = "geforcenow-electron";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8e4071c5bcc9..b8bf405997b2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -612,6 +612,7 @@ mapAliases {
   gdc = throw "gdc has been removed from Nixpkgs, as recent versions require complex bootstrapping"; # Added 2025-08-08
   gdmd = throw "gdmd has been removed from Nixpkgs, as it depends on GDC which was removed"; # Added 2025-08-08
   geos_3_9 = throw "geos_3_9 has been removed from nixpkgs. Please use a more recent 'geos' instead."; # Added 2025-09-21
+  gfn-electron = throw "gfn-electron has been removed from Nixpkgs as it's abandoned upstream"; # Added 2025-11-05
   gfortran9 = throw "gfortran9 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08
   gfortran10 = throw "gfortran10 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08
   gfortran11 = throw "gfortran11 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08
