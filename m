From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] deckboard: init at 3.1.4
Date: Fri, 09 Jan 2026 13:31:00 +0000
Message-ID: <478413.patch.6b53e8e30a6d@nixpkgs.nixlore.dev>
In-Reply-To: <478413@nixpkgs.nixlore.dev>
References: <478413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478413/commits/6b53e8e30a6d4226714f41935d6b90b22e895d7f
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deckboard/package.nix | 53 +++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/de/deckboard/package.nix

diff --git a/pkgs/by-name/de/deckboard/package.nix b/pkgs/by-name/de/deckboard/package.nix
new file mode 100644
index 000000000000..0f4e4d824451
--- /dev/null
+++ b/pkgs/by-name/de/deckboard/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+  makeWrapper,
+  nix-update-script,
+  ...
+}:
+appimageTools.wrapType2 rec {
+  pname = "deckboard";
+  version = "3.1.4";
+  src = fetchurl {
+    url = "https://github.com/rivafarabi/deckboard/releases/download/v${version}/Deckboard-${version}.AppImage";
+    hash = "sha256-BNrpxI7c7o5Tx6RhbwNUnqs9Yax64dj3flMQnOw5BK8=";
+  };
+
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  extraBwrapArgs = [
+    "--bind-try /etc/nixos/ /etc/nixos/"
+  ];
+
+  extraPkgs =
+    pkgs: with pkgs; [
+      unzip
+      autoPatchelfHook
+      asar
+      (buildPackages.wrapGAppsHook3.override { inherit makeWrapper; })
+    ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A Stream-deck alternative that turns tablet devices into a stream deck";
+    homepage = "https://deckboard.app/";
+    changelog = "https://github.com/rivafarabi/deckboard/releases/tag/v${version}";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      eveeifyeve
+      guildedthorn
+    ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "deckboard";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
