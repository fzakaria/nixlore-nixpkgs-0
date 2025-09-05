From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cheating-daddy: init at 0.4
Date: Fri, 05 Sep 2025 06:54:45 +0000
Message-ID: <440341.patch.d6a6e12ed414@nixpkgs.nixlore.dev>
In-Reply-To: <440341@nixpkgs.nixlore.dev>
References: <440341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440341/commits/d6a6e12ed4148aebdb0dd6ef3e48b7db6ec35ff4
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/cheating-daddy/package.nix | 97 ++++++++++++++++++++++
 1 file changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/ch/cheating-daddy/package.nix

diff --git a/pkgs/by-name/ch/cheating-daddy/package.nix b/pkgs/by-name/ch/cheating-daddy/package.nix
new file mode 100644
index 000000000000..bc26c2558e70
--- /dev/null
+++ b/pkgs/by-name/ch/cheating-daddy/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  copyDesktopItems,
+  makeWrapper,
+  python3,
+  zip,
+  electron,
+  makeDesktopItem,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "cheating-daddy";
+  version = "0.4";
+
+  src = fetchFromGitHub {
+    owner = "sohzm";
+    repo = "cheating-daddy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yoUHBxiuwFdHF5uvQEFrjONnqBdks5gJgTvX1ME5Vv8=";
+  };
+
+  npmDepsHash = "sha256-HNI0I02tWXJ0Th9oownQ/akXITBs3RlVFpnnmt6kINw=";
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+    (python3.withPackages (ps: with ps; [ setuptools ]))
+    zip
+  ];
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  makeCacheWritable = true;
+
+  preBuild = ''
+    cp --recursive --no-preserve=mode ${electron.dist} electron-dist
+    pushd electron-dist
+    zip -0Xqr ../electron.zip .
+    popd
+    rm --recursive electron-dist
+    substituteInPlace node_modules/@electron/packager/dist/packager.js \
+      --replace-fail "await this.getElectronZipPath(downloadOpts)" "\"$(pwd)/electron.zip\""
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    npm run package
+
+    runHook postBuild
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "cheating-daddy";
+      desktopName = "Cheating Daddy";
+      genericName = "AI Assistant";
+      comment = "AI assistant for interviews and learning";
+      exec = "cheating-daddy";
+      terminal = false;
+      icon = "cheating-daddy";
+      categories = [
+        "Development"
+        "Education"
+      ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/cheating-daddy
+    cp --recursive out/*/{locales,resources{,.pak}} $out/share/cheating-daddy
+    makeWrapper ${lib.getExe electron} $out/bin/cheating-daddy \
+      --add-flags $out/share/cheating-daddy/resources/app.asar \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
+      --inherit-argv0
+    install -D --mode=0644 src/assets/logo.png $out/share/icons/hicolor/512x512/apps/cheating-daddy.png
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/sohzm/cheating-daddy/releases/tag/${finalAttrs.src.tag}";
+    description = "Real-time AI assistant that provides contextual help during video calls, interviews, presentations, and meetings using screen capture and audio analysis";
+    homepage = "https://github.com/sohzm/cheating-daddy";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "cheating-daddy";
+    maintainers = with lib.maintainers; [ kyehn ];
+    platforms = lib.platforms.linux;
+  };
+})
