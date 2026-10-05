From: "Divya Cote" <divya.cote@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tastytrade: init at 0.60.0
Date: Mon, 05 Oct 2026 19:39:03 +0000
Message-ID: <570601.patch.dc81b30e122b@nixpkgs.nixlore.dev>
In-Reply-To: <570601@nixpkgs.nixlore.dev>
References: <570601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570601/commits/dc81b30e122b175a1b3ed10c455408ea8a62517d
X-GitHub-Login: divyacote
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ta/tastytrade/package.nix | 51 ++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ta/tastytrade/package.nix

diff --git a/pkgs/by-name/ta/tastytrade/package.nix b/pkgs/by-name/ta/tastytrade/package.nix
new file mode 100644
index 000000000000..fa1186ac409e
--- /dev/null
+++ b/pkgs/by-name/ta/tastytrade/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  writeShellScript,
+  curl,
+  yq,
+  common-updater-scripts,
+}:
+
+appimageTools.wrapType2 (finalAttrs: {
+  pname = "tastytrade";
+  version = "0.60.0";
+
+  src = fetchurl {
+    url = "https://download.tastytrade.com/desktop-2.0/tastytrade-linux-x86_64-${finalAttrs.version}.AppImage";
+    hash = "sha512-xhoavRXrvBCatz7922MRIa6FdIev6vQqvsZg4SGDsbUd5lfLCtOQs8zn2iPInlu/nkvlFpM+g13fwyXWyOJqYw==";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Electron dlopens libnotify for desktop notifications
+  extraPkgs = pkgs: [ pkgs.libnotify ];
+
+  extraInstallCommands = ''
+    install -Dm444 ${finalAttrs.contents}/tastytrade.desktop -t $out/share/applications
+    install -Dm444 ${finalAttrs.contents}/usr/share/icons/hicolor/512x512/apps/tastytrade.png \
+      -t $out/share/icons/hicolor/512x512/apps
+    substituteInPlace $out/share/applications/tastytrade.desktop \
+      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=tastytrade %U'
+  '';
+
+  passthru.updateScript = writeShellScript "update-tastytrade" ''
+    set -euo pipefail
+    yml=$(${lib.getExe curl} -fsS https://download.tastytrade.com/desktop-2.0/latest-linux.yml)
+    version=$(${lib.getExe yq} -r .version <<<"$yml")
+    hash=$(${lib.getExe yq} -r .sha512 <<<"$yml")
+    ${lib.getExe' common-updater-scripts "update-source-version"} tastytrade "$version" "sha512-$hash"
+  '';
+
+  meta = {
+    description = "Desktop trading platform for stocks, options and futures";
+    homepage = "https://tastytrade.com";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ divyacote ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "tastytrade";
+  };
+})
