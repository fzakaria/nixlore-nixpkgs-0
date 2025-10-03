From: "ekisu" <dts.ramon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vita3k: init at 3821
Date: Fri, 03 Oct 2025 05:27:08 +0000
Message-ID: <448144.patch.9109f5749810@nixpkgs.nixlore.dev>
In-Reply-To: <448144@nixpkgs.nixlore.dev>
References: <448144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448144/commits/9109f5749810173c08090a62f2a1d418f945ca36
X-GitHub-Login: ekisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vita3k/package.nix | 44 ++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/vi/vita3k/package.nix

diff --git a/pkgs/by-name/vi/vita3k/package.nix b/pkgs/by-name/vi/vita3k/package.nix
new file mode 100644
index 000000000000..3be34a8c632e
--- /dev/null
+++ b/pkgs/by-name/vi/vita3k/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  appimageTools,
+  makeWrapper,
+  nix-update-script,
+  fetchurl,
+}:
+
+appimageTools.wrapType2 rec {
+  pname = "vita3k";
+  version = "3821";
+
+  src = fetchurl {
+    url = "https://github.com/Vita3K/Vita3K-builds/releases/download/${version}/Vita3K-x86_64.AppImage";
+    sha256 = "sha256-U2sGt8zHGODes2DB7qK5xJVAhkxyQ6ku/UCmd1D1184=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  extraPkgs = pkgs: [ pkgs.sdl3 ];
+  extraInstallCommands =
+    let
+      appimageContents = appimageTools.extract { inherit pname version src; };
+    in
+    ''
+      install -Dm444 ${appimageContents}/vita3k.desktop -t $out/share/applications
+      substituteInPlace $out/share/applications/vita3k.desktop \
+        --replace-fail "Exec=Vita3K" "Exec=vita3k"
+      cp -r ${appimageContents}/usr/share/icons $out/share
+      wrapProgram $out/bin/vita3k \
+        --set APPIMAGE 1
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Experimental PlayStation Vita emulator";
+    homepage = "https://vita3k.org/";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ ekisu ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "vita3k";
+  };
+}
