From: "merrinx" <gako.footwork856@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] raiderio-client: init at 4.10.7
Date: Wed, 15 Apr 2026 16:21:38 +0000
Message-ID: <510344.patch.2ee48c48ed41@nixpkgs.nixlore.dev>
In-Reply-To: <510344@nixpkgs.nixlore.dev>
References: <510344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510344/commits/2ee48c48ed41610dfac1729e3853dcefa847c875
X-GitHub-Login: Gako358
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raiderio-client/package.nix | 46 +++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ra/raiderio-client/package.nix

diff --git a/pkgs/by-name/ra/raiderio-client/package.nix b/pkgs/by-name/ra/raiderio-client/package.nix
new file mode 100644
index 000000000000..a04ccd2927d3
--- /dev/null
+++ b/pkgs/by-name/ra/raiderio-client/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  nix-update-script,
+}:
+
+let
+  version = "4.12.0";
+  pname = "raiderio-client";
+
+  src = fetchurl {
+    url = "https://github.com/RaiderIO/raiderio-client-builds/releases/download/v${version}/RaiderIO_Installer_Linux_x86_64.AppImage";
+    hash = "sha256-iHZ18buYGxP8qEs/Bp10QYS/0wwAUj5rbPprJH/3QLk=";
+  };
+
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  passthru.updateScript = nix-update-script { };
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/scalable/${pname}.svg \
+      $out/share/icons/hicolor/scalable/apps/${pname}.svg
+  '';
+
+  meta = {
+    description = "RaiderIO Desktop Client for World of Warcraft Mythic+ and Raid tracking";
+    longDescription = ''
+      The RaiderIO Desktop Client keeps your Raider.IO addon up to date and
+      provides Mythic+ and Raid profile data for World of Warcraft players.
+    '';
+    mainProgram = "raiderio-client";
+    homepage = "https://raider.io/addon";
+    downloadPage = "https://github.com/RaiderIO/raiderio-client-builds/releases";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ Gako358 ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
