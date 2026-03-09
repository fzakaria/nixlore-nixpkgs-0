From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] air-sdk: init at 51.3.1.2
Date: Mon, 09 Mar 2026 02:23:00 +0000
Message-ID: <498098.patch.6c4d7ebd1ec7@nixpkgs.nixlore.dev>
In-Reply-To: <498098@nixpkgs.nixlore.dev>
References: <498098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498098/commits/6c4d7ebd1ec7e7577f708413cd43a80dc930d9b6
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/air-sdk/package.nix   | 124 ++++++++++++++++++++++++++
 pkgs/by-name/ai/air-sdk/setup-hook.sh |   4 +
 pkgs/by-name/ai/air-sdk/update.sh     |   5 ++
 3 files changed, 133 insertions(+)
 create mode 100644 pkgs/by-name/ai/air-sdk/package.nix
 create mode 100644 pkgs/by-name/ai/air-sdk/setup-hook.sh
 create mode 100755 pkgs/by-name/ai/air-sdk/update.sh

diff --git a/pkgs/by-name/ai/air-sdk/package.nix b/pkgs/by-name/ai/air-sdk/package.nix
new file mode 100644
index 000000000000..733056fe9f3f
--- /dev/null
+++ b/pkgs/by-name/ai/air-sdk/package.nix
@@ -0,0 +1,124 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  autoPatchelfHook,
+  makeWrapper,
+  versionCheckHook,
+  replaceVars,
+  file,
+  gtk3,
+  glib,
+  gdk-pixbuf,
+  libx11,
+  libxcursor,
+  fontconfig,
+  freetype,
+  pango,
+  libxrender,
+  cairo,
+  zlib,
+  libxml2_13,
+  nss,
+  nspr,
+  libGL,
+  jre,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "air-sdk";
+  version = "51.3.1.2";
+
+  src = fetchzip {
+    name = "AIRSDK_Linux";
+    url = "https://airsdk.harman.com/api/versions/${finalAttrs.version}/sdks/AIRSDK_Linux.zip?license=accepted";
+    extension = "zip";
+    stripRoot = false;
+    hash = "sha256-BeDvdI4t960EFwMlOTQMIVd4vbEI9Ibm2S2/bCA/gj0=";
+  };
+
+  nativeBuildInputs = [
+    file
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    gtk3
+    glib
+    stdenv.cc.cc
+    gdk-pixbuf
+    libx11
+    libxcursor
+    fontconfig
+    freetype
+    pango
+    libxrender
+    cairo
+    zlib
+    libxml2_13
+    nss
+    nspr
+    libGL
+  ];
+
+  postPatch = ''
+    patchShebangs bin/configure_linux.sh
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    bin/configure_linux.sh ${if stdenv.hostPlatform.isx86 then "x86_64" else "arm64"}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    phome=$out/share/AIRSDK
+    mkdir -p $phome
+    cp -r * $phome
+
+    mkdir -p $out/bin
+    for bin in aasdoc acompc adl adt amxmlc asdoc compc fdb fontswf mxmlc optimizer swcdepends swfcompress swfdump swfencrypt; do
+      if [[ $(file -b --mime-encoding $phome/bin/$bin) != binary ]]; then
+        sed -i '1{/^#!/!i #!/bin/sh
+      }' $phome/bin/$bin
+      fi
+      chmod +x $phome/bin/$bin
+      wrapProgram $phome/bin/$bin --prefix PATH : ${lib.makeBinPath [ jre ]} --inherit-argv0
+      ln -s $phome/bin/$bin $out/bin/$bin
+    done
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckKeepEnvironment = [ "PATH" ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "-version";
+
+  setupHook = ./setup-hook.sh;
+
+  passthru = {
+    sdk = "${finalAttrs.finalPackage}/share/AIRSDK";
+    runtime = "${finalAttrs.finalPackage}/share/AIRSDK";
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "SDK to build AIR applications with ActionScript 3.0 using Adobe Flex and Adobe Flash";
+    homepage = "https://airsdk.harman.com";
+    downloadPage = "https://airsdk.harman.com/download";
+    changelog = "https://airsdk.harman.com/release_notes";
+    license = lib.licenses.unfreeRedistributable;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "adt";
+  };
+})
diff --git a/pkgs/by-name/ai/air-sdk/setup-hook.sh b/pkgs/by-name/ai/air-sdk/setup-hook.sh
new file mode 100644
index 000000000000..6b282fa339f7
--- /dev/null
+++ b/pkgs/by-name/ai/air-sdk/setup-hook.sh
@@ -0,0 +1,4 @@
+preConfigureHooks+=(setupAirSdkEnv)
+setupAirSdkEnv() {
+    export AIR_HOME="@out@/share/AIRSDK"
+}
diff --git a/pkgs/by-name/ai/air-sdk/update.sh b/pkgs/by-name/ai/air-sdk/update.sh
new file mode 100755
index 000000000000..2f1434e75218
--- /dev/null
+++ b/pkgs/by-name/ai/air-sdk/update.sh
@@ -0,0 +1,5 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+
+version="$(curl -sL https://api.airsdk.harman.com/releases/latest/urls | jq -r .AIR_Linux | grep -oE '([0-9]+\.)+[0-9]+')"
+update-source-version air-sdk "$version"
