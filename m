From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grooveauthor: init at 1.1.3
Date: Tue, 16 Sep 2025 17:11:47 +0000
Message-ID: <443511.patch.5ee7dca6a11a@nixpkgs.nixlore.dev>
In-Reply-To: <443511@nixpkgs.nixlore.dev>
References: <443511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443511/commits/5ee7dca6a11aa71cf4e26dc7f1c8462dda15aa3c
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/gr/grooveauthor/package.nix | 95 ++++++++++++++++++++++++
 1 file changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/gr/grooveauthor/package.nix

diff --git a/pkgs/by-name/gr/grooveauthor/package.nix b/pkgs/by-name/gr/grooveauthor/package.nix
new file mode 100644
index 000000000000..261ac7b44723
--- /dev/null
+++ b/pkgs/by-name/gr/grooveauthor/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  autoPatchelfHook,
+  copyDesktopItems,
+  makeDesktopItem,
+  wrapGAppsHook3,
+  alsa-lib,
+  dotnetCorePackages,
+  gtk3,
+  libGL,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "grooveauthor";
+  version = "1.1.3";
+
+  src = fetchzip {
+    url = "https://github.com/PerryAsleep/GrooveAuthor/releases/download/v${finalAttrs.version}/GrooveAuthor-v${finalAttrs.version}-linux-x64.tar.gz";
+    hash = "sha256-XuELs7Sj/M32ros5clKxKuVo/CdCja39Lwc+zsFGvFU=";
+    stripRoot = false;
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    wrapGAppsHook3
+  ];
+
+  runtimeDependencies = [ gtk3 ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      desktopName = "GrooveAuthor";
+      name = finalAttrs.pname;
+      genericName = "Editor for StepMania";
+      icon = "GrooveAuthor";
+      exec = "GrooveAuthor";
+      categories = [
+        "AudioVideo"
+        "AudioVideoEditing"
+      ];
+      keywords = [
+        "GrooveAuthor"
+        "StepMania"
+        "ITG"
+        "ITGmania"
+        "DDR"
+        "PIU"
+        "Pump It Up"
+        "Dance"
+        "StepF2"
+        "StepP1"
+      ];
+      prefersNonDefaultGPU = true;
+      singleMainWindow = true;
+      terminal = false;
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm444 grooveauthor/Icon.svg $out/share/icons/hicolor/scalable/apps/GrooveAuthor.svg
+    mv grooveauthor $out/bin
+    rm $out/bin/{GrooveAuthor.desktop,Icon.svg}
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --set DOTNET_ROOT ${dotnetCorePackages.runtime_8_0}/share/dotnet
+      --suffix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          alsa-lib
+          libGL
+        ]
+      }"
+    )
+  '';
+
+  meta = {
+    description = "GrooveAuthor is an editor for authoring StepMania charts";
+    homepage = "https://github.com/PerryAsleep/GrooveAuthor";
+    license = with lib.licenses; [
+      mit
+      mspl
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "GrooveAuthor";
+  };
+})
