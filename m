From: "Cris Nguyen" <camnm.youthplus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paper-design: init at 0.5.5
Date: Mon, 24 Aug 2026 15:53:51 +0000
Message-ID: <556116.patch.988ba42053e4@nixpkgs.nixlore.dev>
In-Reply-To: <556116@nixpkgs.nixlore.dev>
References: <556116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556116/commits/988ba42053e4b2f3d492182f0b8de1536879d4c3
X-GitHub-Login: CrisAutomata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paper-design/package.nix | 77 ++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/pa/paper-design/package.nix

diff --git a/pkgs/by-name/pa/paper-design/package.nix b/pkgs/by-name/pa/paper-design/package.nix
new file mode 100644
index 000000000000..ee55d45838ad
--- /dev/null
+++ b/pkgs/by-name/pa/paper-design/package.nix
@@ -0,0 +1,77 @@
+{
+  appimageTools,
+  asar,
+  common-updater-scripts,
+  curl,
+  fetchurl,
+  gnused,
+  lib,
+  writeShellApplication,
+}:
+
+let
+  pname = "paper-design";
+  version = "0.5.5";
+
+  # The public download link always redirects to the newest build, so
+  # pin ToDesktop's real per-build URL instead. Its build id isn't
+  # derivable from the version, so updateScript replaces the whole URL.
+  src = fetchurl {
+    url = "https://download.todesktop.com/2601167vjw8xe/paper-desktop-0.5.5-build-2608248vduqftg0-x86_64.AppImage";
+    hash = "sha256-Lrfs5NPbJpF7taUigNg8sICX774tVwF7MkJqNQR4iLw=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+
+    # Get rid of the autoupdater
+    postExtract = ''
+      ${lib.getExe asar} extract $out/resources/app.asar app
+      sed -i 's/async isUpdateAvailable.*/async isUpdateAvailable(updateInfo) { return false;/g' app/node_modules/electron-updater/out/AppUpdater.js
+      ${lib.getExe asar} pack app $out/resources/app.asar
+    '';
+  };
+in
+(appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/paper-desktop.desktop $out/share/applications/paper-design.desktop
+    install -Dm444 ${appimageContents}/paper-desktop.png $out/share/icons/hicolor/1024x1024/apps/paper-design.png
+    substituteInPlace $out/share/applications/paper-design.desktop \
+      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=paper-design %U' \
+      --replace-fail 'Icon=paper-desktop' 'Icon=paper-design'
+  '';
+
+  passthru.updateScript = writeShellApplication {
+    name = "update-paper-design";
+    runtimeInputs = [
+      common-updater-scripts
+      curl
+      gnused
+    ];
+    text = ''
+      feed="$(curl -sf https://download.todesktop.com/2601167vjw8xe/latest-linux.yml)"
+      version="$(echo "$feed" | sed -n 's/^version: *//p')"
+      path="$(echo "$feed" | sed -n 's/^path: *//p')"
+      update-source-version paper-design "$version" "" \
+        "https://download.todesktop.com/2601167vjw8xe/$path"
+    '';
+  };
+
+  meta = {
+    description = "Native desktop client for a browser-based collaborative design tool";
+    homepage = "https://paper.design";
+    changelog = "https://paper.design/build-log";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ crisautomata ];
+    mainProgram = "paper-design";
+    platforms = [ "x86_64-linux" ];
+  };
+}).overrideAttrs
+  {
+    # wrapType2 extracts `src` itself for the runtime contents, ignoring
+    # appimageContents above, so the autoupdater patch never took effect
+    # without this override.
+    contents = appimageContents;
+  }
