From: "Andreas Fehn" <fehnomenal@fehn.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dust3d: init at 1.1.6, dust3d-unstable: init at 1.1.6-unstable-2026-09-27
Date: Sun, 27 Sep 2026 13:10:29 +0000
Message-ID: <567487.patch.a38dcafc023b@nixpkgs.nixlore.dev>
In-Reply-To: <567487@nixpkgs.nixlore.dev>
References: <567487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567487/commits/a38dcafc023bdf709db8d44f99f8fc59b772831d
X-GitHub-Login: fehnomenal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dust3d/mimetype.xml |   8 ++
 pkgs/by-name/du/dust3d/package.nix  | 151 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |   2 +
 3 files changed, 161 insertions(+)
 create mode 100644 pkgs/by-name/du/dust3d/mimetype.xml
 create mode 100644 pkgs/by-name/du/dust3d/package.nix

diff --git a/pkgs/by-name/du/dust3d/mimetype.xml b/pkgs/by-name/du/dust3d/mimetype.xml
new file mode 100644
index 000000000000..bc7895861fd5
--- /dev/null
+++ b/pkgs/by-name/du/dust3d/mimetype.xml
@@ -0,0 +1,8 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
+  <mime-type type="application/x-ds3">
+    <comment xml:lang="en">Dust3D Document</comment>
+    <glob pattern="*.ds3"/>
+    <icon name="dust3d"/>
+  </mime-type>
+</mime-info>
diff --git a/pkgs/by-name/du/dust3d/package.nix b/pkgs/by-name/du/dust3d/package.nix
new file mode 100644
index 000000000000..8039a19eae24
--- /dev/null
+++ b/pkgs/by-name/du/dust3d/package.nix
@@ -0,0 +1,151 @@
+{
+  versionType ? "stable",
+
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch2,
+  gitUpdater,
+  unstableGitUpdater,
+  fetchurl,
+  makeDesktopItem,
+  copyDesktopItems,
+
+  qt6,
+  pipewire,
+}:
+
+let
+  versionInfo =
+    {
+      stable = rec {
+        version = "1.1.6";
+        rev = version;
+        hash = "sha256-iDkEP/MXUaMwGntSalXgBpJZTrQn7lqzX0GnoTZzTc4=";
+        updateScript = gitUpdater;
+
+        patches = [
+          # Adds missing imports of <cstdint> and std:: namespacing
+          # PR merged in master (https://github.com/huxingyi/dust3d/pull/191)
+          (fetchpatch2 {
+            url = "https://github.com/huxingyi/dust3d/commit/2f5fbe61f39c0914a81431df5ee8b08e8e9fa667.diff?full_index=1";
+            hash = "sha256-7eNUVlEiF7AFOGl7TMSDDiHciu8r8fkLN6MQQieLrIg=";
+          })
+
+          # Fixes memory leak with localized punctuation of numbers
+          # PR merged in master (https://github.com/huxingyi/dust3d/pull/197)
+          (fetchpatch2 {
+            url = "https://github.com/huxingyi/dust3d/commit/4487099406aae836d4800b57ed3292111ae751e2.diff?full_index=1";
+            hash = "sha256-85lWZAAFDMQcsrI/iPDJMCVrXBugqMcGu8mvKLo0zus=";
+          })
+
+          # Adds missing import of <cstdint>
+          # PR merged in master (https://github.com/huxingyi/dust3d/pull/199)
+          (fetchpatch2 {
+            url = "https://github.com/huxingyi/dust3d/commit/26acb0a77a0ee6938076ccb68487d2adc0e40d46.diff?full_index=1";
+            hash = "sha256-P1EsC6w6nhfr7rgDLcoq/4f70Qjm+KqMzQlWC7Vjcd0=";
+          })
+        ];
+      };
+
+      unstable = {
+        version = "1.1.6-unstable-2026-09-27";
+        rev = "bde0ef02c5bd204758e06535cd6b4ba5b69f4eba";
+        hash = "sha256-DYJpBB8dS2gt4eLhfgggWqALAEszmWRpDGfHoAf0iho=";
+        updateScript = unstableGitUpdater;
+
+        patches = [ ];
+      };
+    }
+    .${versionType};
+
+  icon = fetchurl {
+    url = "https://web.archive.org/web/20230126035134if_/https://dust3d.org/images/dust3d-icon-gray.png";
+    hash = "sha256-YDu5WddWlFOxFVQwPl8lIPhhW3Ds1QwJpUVgEAyDivg=";
+  };
+
+in
+
+stdenv.mkDerivation {
+  pname = "dust3d";
+  inherit (versionInfo) version patches;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    inherit (versionInfo) rev hash;
+
+    owner = "huxingyi";
+    repo = "dust3d";
+  };
+
+  postPatch = lib.optionalString (versionType == "unstable") ''
+    substituteInPlace application/application.pro \
+      --replace-fail "HUMAN_VERSION = " "HUMAN_VERSION = \"${versionInfo.version}\" #" \
+      --replace-fail "VERSION = " "VERSION = ${versionInfo.version} #"
+  '';
+
+  nativeBuildInputs = [
+    qt6.qtbase
+    qt6.qtmultimedia
+    qt6.wrapQtAppsHook
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    qt6.qtmultimedia
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    cd application
+    qmake
+
+    runHook postConfigure
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -t $out/bin dust3d
+
+    mkdir -p $out/share/{icons/hicolor/512x512/apps,mime/packages}
+    cp ${./mimetype.xml} $out/share/mime/packages/dust3d.xml
+    cp ${icon} $out/share/icons/hicolor/512x512/apps/dust3d.png
+
+    runHook postInstall
+  '';
+
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    qtWrapperArgs+=(--prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ pipewire ]}")
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Dust3D";
+      desktopName = "Dust3D";
+      exec = "dust3d %f";
+      comment = "Cross-platform 3D modeling software";
+      icon = "dust3d";
+      mimeTypes = [ "application/x-ds3" ];
+    })
+  ];
+
+  passthru.updateScript = versionInfo.updateScript;
+
+  meta = {
+    changelog = "https://github.com/huxingyi/dust3d/blob/${versionInfo.rev}/CHANGELOGS";
+    description = "Cross-platform 3D modeling software";
+    longDescription = ''
+      Dust3D is a cross-platform 3D modeling software that makes it easy to create low poly 3D models for video games, 3D printing, and more.
+    '';
+    homepage = "https://dust3d.org/";
+    license = lib.licenses.mit;
+    mainProgram = "dust3d";
+    maintainers = with lib.maintainers; [
+      fehnomenal
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 714bce2d5b70..55b651c8de92 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8372,6 +8372,8 @@ with pkgs;
 
   drawterm-wayland = callPackage ../by-name/dr/drawterm/package.nix { withWayland = true; };
 
+  dust3d-unstable = callPackage ../by-name/du/dust3d/package.nix { versionType = "unstable"; };
+
   eclipses = recurseIntoAttrs (callPackage ../applications/editors/eclipse { });
 
   electrum = callPackage ../applications/misc/electrum { };
