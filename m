From: "Naved124" <nk7987513533@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] riffle: init at 1.0.4
Date: Tue, 06 Oct 2026 15:46:24 +0000
Message-ID: <570928.patch.97e7d550d442@nixpkgs.nixlore.dev>
In-Reply-To: <570928@nixpkgs.nixlore.dev>
References: <570928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570928/commits/97e7d550d44285b656b072088a596f1eda530053
X-GitHub-Login: Naved124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/riffle/package.nix | 62 ++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ri/riffle/package.nix

diff --git a/pkgs/by-name/ri/riffle/package.nix b/pkgs/by-name/ri/riffle/package.nix
new file mode 100644
index 000000000000..c7f3d504589a
--- /dev/null
+++ b/pkgs/by-name/ri/riffle/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  qt6,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "riffle";
+  version = "1.0.4";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Naved124";
+    repo = "riffle";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hH9zUjULqeohUXaj67P2CMDzbZBkZajfW2M8JGH5HaM=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    pyqt6
+    pyqt6-webengine
+    beautifulsoup4
+  ];
+
+  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtwayland
+  ];
+
+  dontWrapQtApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  postInstall = ''
+    install -Dm644 packaging/flashcard-viewer.desktop $out/share/applications/flashcard-viewer.desktop
+    substituteInPlace $out/share/applications/flashcard-viewer.desktop \
+      --replace-fail "@EXEC@" "flashcard-viewer"
+    install -Dm644 flashcard_viewer/ui/icon.png $out/share/icons/hicolor/512x512/apps/flashcard-viewer.png
+  '';
+
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+  pythonImportsCheck = [ "flashcard_viewer" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Desktop app for studying HTML and React flashcard decks with quizzes and progress tracking";
+    homepage = "https://github.com/Naved124/riffle";
+    changelog = "https://github.com/Naved124/riffle/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.unfreeRedistributable;
+    maintainers = with lib.maintainers; [ naved124 ];
+    mainProgram = "flashcard-viewer";
+    platforms = lib.platforms.linux;
+  };
+})
