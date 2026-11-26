From: "Konakonai" <215785833+Konakonai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lanner: init at 0.2.0
Date: Thu, 26 Nov 2026 21:22:22 +0000
Message-ID: <593856.patch.f418a4bd7cd2@nixpkgs.nixlore.dev>
In-Reply-To: <593856@nixpkgs.nixlore.dev>
References: <593856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593856/commits/f418a4bd7cd2e96aca77c19303fb6757a165d8b0
X-GitHub-Login: Konakonai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/la/lanner/package.nix | 75 ++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/la/lanner/package.nix

diff --git a/pkgs/by-name/la/lanner/package.nix b/pkgs/by-name/la/lanner/package.nix
new file mode 100644
index 000000000000..ad776ee92d31
--- /dev/null
+++ b/pkgs/by-name/la/lanner/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook4,
+  gtk4,
+  libadwaita,
+  sqlite,
+  zstd,
+  desktop-file-utils,
+  appstream,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lanner";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "Konakonai";
+    repo = "lanner";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zGWqpyeVRDXyUPdaARzKX0O90tqcR6pG/MVHDVGH7VY=";
+  };
+
+  cargoHash = "sha256-NB61ERvQpiv+Kmb4hOOaqAtLvyJuomZFbCN4cx9smVY=";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    sqlite
+    zstd
+  ];
+
+  postInstall = ''
+    install -Dm644 data/io.github.konakonai.Lanner.desktop -t $out/share/applications
+    install -Dm644 data/io.github.konakonai.Lanner.metainfo.xml -t $out/share/metainfo
+    install -Dm644 data/io.github.konakonai.Lanner.svg -t $out/share/icons/hicolor/scalable/apps
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    desktop-file-utils
+    appstream
+    versionCheckHook
+  ];
+  installCheckPhase = ''
+    runHook preInstallCheck
+    desktop-file-validate $out/share/applications/io.github.konakonai.Lanner.desktop
+    appstreamcli validate --no-net $out/share/metainfo/io.github.konakonai.Lanner.metainfo.xml
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Usage, cost and speed of AI coding agents";
+    homepage = "https://github.com/Konakonai/lanner";
+    changelog = "https://github.com/Konakonai/lanner/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ konakonai ];
+    mainProgram = "lanner";
+    platforms = lib.platforms.linux;
+  };
+})
