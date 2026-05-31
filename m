From: "Oliver Hagenauer" <oliverhagenauer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] notion-electron: init at 2.1.0
Date: Sun, 31 May 2026 15:28:08 +0000
Message-ID: <526394.patch.33069bd13969@nixpkgs.nixlore.dev>
In-Reply-To: <526394@nixpkgs.nixlore.dev>
References: <526394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526394/commits/33069bd139697da2251e6791cf28a7d598d36193
X-GitHub-Login: Mowerick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notion-electron/package.nix | 67 +++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/no/notion-electron/package.nix

diff --git a/pkgs/by-name/no/notion-electron/package.nix b/pkgs/by-name/no/notion-electron/package.nix
new file mode 100644
index 000000000000..59702adc08b1
--- /dev/null
+++ b/pkgs/by-name/no/notion-electron/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  makeWrapper,
+  desktop-file-utils,
+  electron,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "notion-electron";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "anechunaev";
+    repo = "notion-electron";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pFPGkE2XwlBEbitl0OatfQAht1TmcErnVMZCFYjwZ8I=";
+  };
+
+  npmDepsHash = "sha256-EMY7Y95bp12+jLn5Wv6x134utA0LFqldP/d8zHrs/RI=";
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    desktop-file-utils
+  ];
+
+  npmFlags = [ "--ignore-scripts" ];
+
+  dontNpmBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/notion-electron
+    mkdir -p $out/bin
+    mkdir -p $out/share/icons/hicolor/256x256/apps
+    mkdir -p $out/share/applications
+
+    cp -r . $out/lib/notion-electron/
+
+    cp notion-electron.desktop $out/share/applications/
+    cp notion-electron.png $out/share/icons/hicolor/256x256/apps/
+
+    desktop-file-edit \
+      --set-key="Exec" --set-value="notion-electron %U" \
+      $out/share/applications/notion-electron.desktop
+
+    makeWrapper ${electron}/bin/electron $out/bin/notion-electron \
+              --add-flags "$out/lib/notion-electron"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Enhanced Notion Desktop client for Linux";
+    homepage = "https://github.com/anechunaev/notion-electron";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Mowerick ];
+    platforms = lib.platforms.linux;
+    mainProgram = "notion-electron";
+  };
+})
