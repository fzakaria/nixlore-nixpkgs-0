From: "Mani Hindrich" <mani@hindrich.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vault-launcher: init at 0.1.0
Date: Mon, 12 Oct 2026 12:27:05 +0000
Message-ID: <573176.patch.5b843ef2b51f@nixpkgs.nixlore.dev>
In-Reply-To: <573176@nixpkgs.nixlore.dev>
References: <573176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573176/commits/5b843ef2b51fb26554cbc13a8cd9b1f3623de1dc
X-GitHub-Login: manihindrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/va/vault-launcher/package.nix | 66 ++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/va/vault-launcher/package.nix

diff --git a/pkgs/by-name/va/vault-launcher/package.nix b/pkgs/by-name/va/vault-launcher/package.nix
new file mode 100644
index 000000000000..7612b20447e0
--- /dev/null
+++ b/pkgs/by-name/va/vault-launcher/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+  qt6,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "vault-launcher";
+  version = "0.1.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "manihindrich";
+    repo = "VaultLauncher";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-voc1tvSuyY39QHYCROKE9dDicoSMtmTpTD0HY7FW4BY=";
+  };
+
+  build-system = [ python3Packages.hatchling ];
+
+  dependencies = [ python3Packages.pyside6 ];
+
+  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qtwayland
+  ];
+
+  # Wrap the Python entry point with the Qt environment instead of a second wrapper.
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  postInstall = ''
+    install -Dm644 data/io.github.manihindrich.VaultLauncher.desktop -t $out/share/applications
+    # Use Obsidian's own icon, which the Obsidian package provides.
+    substituteInPlace $out/share/applications/io.github.manihindrich.VaultLauncher.desktop \
+      --replace-fail "Icon=io.github.manihindrich.VaultLauncher" "Icon=obsidian"
+    install -Dm644 data/io.github.manihindrich.VaultLauncher.metainfo.xml -t $out/share/metainfo
+    install -Dm644 src/vault_launcher/resources/app-icon.svg \
+      $out/share/icons/hicolor/scalable/apps/io.github.manihindrich.VaultLauncher.svg
+  '';
+
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+  pythonImportsCheck = [ "vault_launcher" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Small window to pick an Obsidian vault and open it";
+    homepage = "https://github.com/manihindrich/VaultLauncher";
+    changelog = "https://github.com/manihindrich/VaultLauncher/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ manihindrich ];
+    mainProgram = "vault-launcher";
+    platforms = lib.platforms.linux;
+  };
+})
