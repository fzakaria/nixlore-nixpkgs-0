From: "chuu-p" <chuu801@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] slippi-launcher: init at 2.13.3
Date: Sat, 07 Feb 2026 22:26:04 +0000
Message-ID: <488107.patch.60b3d0b6230a@nixpkgs.nixlore.dev>
In-Reply-To: <488107@nixpkgs.nixlore.dev>
References: <488107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488107/commits/60b3d0b6230aa56e6fe3a0dd87dc04e2aaff5c39
X-GitHub-Login: chuu-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slippi-launcher/package.nix | 68 +++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/sl/slippi-launcher/package.nix

diff --git a/pkgs/by-name/sl/slippi-launcher/package.nix b/pkgs/by-name/sl/slippi-launcher/package.nix
new file mode 100644
index 000000000000..ccd878f1d5dc
--- /dev/null
+++ b/pkgs/by-name/sl/slippi-launcher/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  appimageTools,
+  undmg,
+}: let
+  pname = "slippi-launcher";
+  version = "2.13.3";
+
+  src =
+    fetchurl
+    {
+      x86_64-linux = {
+        url = "https://github.com/project-slippi/slippi-launcher/releases/download/v${version}/Slippi-Launcher-${version}-x86_64.AppImage";
+        hash = "sha256-5tFl0ezk/yMkfd59kUKxGZBvt5MqnoCvxRSepy7O8BQ=";
+      };
+    }
+      .${
+      stdenv.system
+    } or (throw "Unsupported system: ${stdenv.system}");
+
+  meta = {
+    homepage = "https://slippi.gg/";
+    description = "The way to play Slippi Online and watch replays.";
+    mainProgram = "slippi-launcher";
+    changelog = "https://github.com/project-slippi/slippi-launcher/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    platforms = [
+      "x86_64-linux"
+    ];
+    maintainers = with lib.maintainers; [
+      chuu
+    ];
+  };
+in
+  appimageTools.wrapType2 {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+
+    extraInstallCommands = let
+      appimageContents = appimageTools.extract {
+        inherit pname version src;
+      };
+    in ''
+      # Install desktop entry
+      install -Dm444 \
+        ${appimageContents}/slippi-launcher.desktop \
+        $out/share/applications/slippi-launcher.desktop
+
+      # Install icon
+      install -Dm444 \
+        ${appimageContents}/slippi-launcher.png \
+        $out/share/pixmaps/slippi-launcher.png
+
+      # Fix Exec line in desktop file to point to wrapped binary
+      substituteInPlace $out/share/applications/slippi-launcher.desktop \
+        --replace-fail 'Exec=AppRun' 'Exec=slippi-launcher'
+
+      # Some Electron desktop files include extra args – be defensive
+      substituteInPlace $out/share/applications/slippi-launcher.desktop \
+        --replace 'Exec=AppRun %U' 'Exec=slippi-launcher %U'
+    '';
+  }
