From: "PascalOrdano18" <pascalordanodev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] superset: init at 1.31.0
Date: Tue, 29 Sep 2026 13:37:16 +0000
Message-ID: <568261.patch.68947ebbc536@nixpkgs.nixlore.dev>
In-Reply-To: <568261@nixpkgs.nixlore.dev>
References: <568261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568261/commits/68947ebbc536be60130c28a980add6a379da7e29
X-GitHub-Login: PascalOrdano18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/su/superset/package.nix | 45 ++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/su/superset/package.nix

diff --git a/pkgs/by-name/su/superset/package.nix b/pkgs/by-name/su/superset/package.nix
new file mode 100644
index 000000000000..94647795f51e
--- /dev/null
+++ b/pkgs/by-name/su/superset/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  nix-update-script,
+}:
+
+let
+  pname = "superset";
+  version = "1.31.0";
+
+  src = fetchurl {
+    url = "https://github.com/superset-sh/superset/releases/download/desktop-v${version}/superset-${version}-x86_64.AppImage";
+    hash = "sha256-g9k4N4JkZkfNHuPyvnyaAjxoPK0kH4tbBwfGBA6hH5M=";
+  };
+
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/superset.desktop -t $out/share/applications
+    # Upstream's desktop entry launches the AppImage's internal AppRun, which is not on PATH
+    substituteInPlace $out/share/applications/superset.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=superset'
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=desktop-v(.*)" ];
+  };
+
+  meta = {
+    description = "Desktop app for orchestrating multiple coding agents in parallel git worktrees";
+    homepage = "https://superset.sh";
+    changelog = "https://github.com/superset-sh/superset/releases/tag/desktop-v${version}";
+    downloadPage = "https://github.com/superset-sh/superset/releases";
+    license = lib.licenses.elastic20;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ PascalOrdano18 ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "superset";
+  };
+}
