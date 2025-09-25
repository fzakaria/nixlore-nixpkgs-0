From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 2048-qt: init at 0.1.6
Date: Thu, 25 Sep 2025 19:18:59 +0000
Message-ID: <446127.patch.b813f5deaa43@nixpkgs.nixlore.dev>
In-Reply-To: <446127@nixpkgs.nixlore.dev>
References: <446127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446127/commits/b813f5deaa4310b1f848ebd580fdab4ecdd470c6
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_2/_2048-qt/package.nix | 79 ++++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/_2/_2048-qt/package.nix

diff --git a/pkgs/by-name/_2/_2048-qt/package.nix b/pkgs/by-name/_2/_2048-qt/package.nix
new file mode 100644
index 000000000000..cd7a00ffa615
--- /dev/null
+++ b/pkgs/by-name/_2/_2048-qt/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  libsForQt5,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "2048-qt";
+  version = "0.1.6";
+
+  src = fetchFromGitHub {
+    owner = "xiaoyong";
+    repo = "2048-Qt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wA4MZlox3X5OKGR9JQ12+JLF1rz8AAJDcxWq7TQSx7k=";
+  };
+
+  postPatch = ''
+    substituteInPlace res/2048-qt.desktop \
+      --replace-fail "#!/usr/bin/env xdg-open" ""
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+    libsForQt5.qmake
+    libsForQt5.qtdeclarative
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qtquickcontrols
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+  ''
+  + (
+    if stdenv.isDarwin then
+      ''
+        mkdir -p "$out/Applications" "$out/bin"
+        cp -r 2048-qt.app "$out/Applications"
+        ln -s "$out/Applications/2048-qt.app/Contents/MacOS/2048-qt" "$out/bin"
+      ''
+    else
+      ''
+        install -Dm755 2048-qt -t "$out/bin"
+      ''
+  )
+  + ''
+    install -Dm644 res/2048-qt.desktop -t "$out/share/applications"
+
+    for p in res/icons/*/apps/2048-qt.*; do
+      install -Dm644 "$p" "$out/share/icons/hicolor/''${p#res/icons/}"
+    done
+
+    installManPage res/man/2048-qt.6
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "The 2048 number game implemented in Qt";
+    homepage = "https://github.com/xiaoyong/2048-Qt";
+    changelog = "https://github.com/xiaoyong/2048-Qt/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "2048-qt";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ Zaczero ];
+  };
+})
