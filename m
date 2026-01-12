From: "Guilherme Fontes" <48162143+gui-baeta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] auto-claude: init at 2.7.2
Date: Mon, 12 Jan 2026 17:14:02 +0000
Message-ID: <479428.patch.4393b3c7f1d7@nixpkgs.nixlore.dev>
In-Reply-To: <479428@nixpkgs.nixlore.dev>
References: <479428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479428/commits/4393b3c7f1d7baecd5d47483885a661fbdd7e42d
X-GitHub-Login: gui-wf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         | 12 +++---
 pkgs/by-name/au/auto-claude/package.nix | 56 +++++++++++++++++++++++++
 2 files changed, 62 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/au/auto-claude/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fece182ea833..44565f9c6b09 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9990,6 +9990,12 @@
     githubId = 76840985;
     name = "GueLaKais";
   };
+  gui-wf = {
+    email = "dev@gui.wf";
+    github = "gui-wf";
+    githubId = 48162143;
+    name = "Guilherme Fontes";
+  };
   guibert = {
     email = "david.guibert@gmail.com";
     github = "dguibert";
@@ -10026,12 +10032,6 @@
     githubId = 6578603;
     name = "Jonas Rembser";
   };
-  gui-wf = {
-    name = "Guilherme Fontes";
-    email = "dev@gui.wf";
-    github = "gui-wf";
-    githubId = 48162143;
-  };
   gurjaka = {
     name = "Gurami Esartia";
     email = "esartia.gurika@gmail.com";
diff --git a/pkgs/by-name/au/auto-claude/package.nix b/pkgs/by-name/au/auto-claude/package.nix
new file mode 100644
index 000000000000..07841de95fd4
--- /dev/null
+++ b/pkgs/by-name/au/auto-claude/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  nix-update-script,
+}:
+let
+  pname = "auto-claude";
+  version = "2.7.2";
+
+  src = fetchurl {
+    url = "https://github.com/AndyMik90/Auto-Claude/releases/download/v${version}/Auto-Claude-${version}-linux-x86_64.AppImage";
+    hash = "sha256-wI6jHRXnc2BcBEHzDDep5JJcpNLOFWzox4rWExBwUoA=";
+  };
+
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraPkgs =
+    pkgs: with pkgs; [
+      libsecret
+      libGL
+      mesa
+    ];
+
+  extraInstallCommands = ''
+    # Install desktop file
+    install -Dm644 ${appimageContents}/auto-claude-ui.desktop \
+      $out/share/applications/${pname}.desktop
+
+    # Install icon (only 4096x4096 available in AppImage)
+    install -Dm644 ${appimageContents}/usr/share/icons/hicolor/4096x4096/apps/auto-claude-ui.png \
+      $out/share/icons/hicolor/4096x4096/apps/${pname}.png
+
+    # Fix desktop file paths
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=${pname} %U' \
+      --replace-fail 'Icon=auto-claude-ui' 'Icon=${pname}'
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Autonomous multi-agent coding framework powered by Claude AI";
+    homepage = "https://github.com/AndyMik90/Auto-Claude";
+    downloadPage = "https://github.com/AndyMik90/Auto-Claude/releases";
+    changelog = "https://github.com/AndyMik90/Auto-Claude/releases/tag/v${version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ gui-wf ];
+    mainProgram = "auto-claude";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
