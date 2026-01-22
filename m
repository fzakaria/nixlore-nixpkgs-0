From: "Vladislav" <118668125+drxxmy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] balatro-mod-manager: init at 0.3.8
Date: Thu, 22 Jan 2026 06:45:45 +0000
Message-ID: <482559.patch.8b9e4a39d58c@nixpkgs.nixlore.dev>
In-Reply-To: <482559@nixpkgs.nixlore.dev>
References: <482559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482559/commits/8b9e4a39d58c6472e75f67c0201c4bb0fe36d938
X-GitHub-Login: drxxmy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ba/balatro-mod-manager/package.nix        | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ba/balatro-mod-manager/package.nix

diff --git a/pkgs/by-name/ba/balatro-mod-manager/package.nix b/pkgs/by-name/ba/balatro-mod-manager/package.nix
new file mode 100644
index 000000000000..5e9f0605c92d
--- /dev/null
+++ b/pkgs/by-name/ba/balatro-mod-manager/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  ...
+}:
+
+let
+  version = "0.3.8";
+  pname = "balatro-mod-manager";
+
+  src = fetchurl {
+    url = "https://github.com/skyline69/balatro-mod-manager/releases/download/v${version}/Balatro.Mod.Manager_${version}_amd64.AppImage";
+    hash = "sha256-O03A4ErrJD31Ltn3BIQVBRb458dtj/zeORqln/gCd40=";
+  };
+
+  appimageContents = appimageTools.extract { inherit pname version src; };
+
+in
+appimageTools.wrapType2 rec {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    # install desktop file
+    install -m 444 -D "${appimageContents}/Balatro Mod Manager.desktop" "$out/share/applications/${pname}.desktop"
+
+    # install icons
+    if [ -d "${appimageContents}/usr/share/icons" ]; then
+      mkdir -p "$out/share/icons"
+      cp -r "${appimageContents}/usr/share/icons"/* "$out/share/icons/"
+    fi
+
+    # patch Exec line
+    substituteInPlace "$out/share/applications/${pname}.desktop" \
+      --replace-fail 'Exec=BMM' 'Exec=${meta.mainProgram}'
+  '';
+
+  meta = {
+    mainProgram = "balatro-mod-manager";
+    description = "Mod manager for Balatro";
+    homepage = "https://github.com/skyline69/balatro-mod-manager";
+    downloadPage = "https://github.com/skyline69/balatro-mod-manager/releases";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ drxxmy ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
