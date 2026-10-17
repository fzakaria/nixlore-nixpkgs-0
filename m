From: "Gabriel Santos de Souza" <gabriel.santosdesouza@dcomp.ufs.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] any2nix-gui: init at 0.1.4
Date: Sat, 17 Oct 2026 17:00:44 +0000
Message-ID: <575331.patch.cbf89d47a945@nixpkgs.nixlore.dev>
In-Reply-To: <575331@nixpkgs.nixlore.dev>
References: <575331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575331/commits/cbf89d47a945b2136ca50e85306f57d8a5b5412e
X-GitHub-Login: gbr-ufs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/any2nix-gui/package.nix | 50 +++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/an/any2nix-gui/package.nix

diff --git a/pkgs/by-name/an/any2nix-gui/package.nix b/pkgs/by-name/an/any2nix-gui/package.nix
new file mode 100644
index 000000000000..29f4341ca7af
--- /dev/null
+++ b/pkgs/by-name/an/any2nix-gui/package.nix
@@ -0,0 +1,50 @@
+{
+  fetchFromGitHub,
+  gtk4,
+  gtksourceview5,
+  lib,
+  libadwaita,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  wrapGAppsHook4,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "any2nix-gui";
+  version = "0.1.4";
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "gbr-ufs";
+    repo = "any2nix";
+    tag = "${finalAttrs.pname}-v${finalAttrs.version}";
+    hash = "sha256-nL07U3D3TS6gz1/yRVrk7Zb7hHdDEB4vVBuRHLlA2xo=";
+  };
+  cargoHash = "sha256-hkk5gnRl+H/RxrbTAouqDqZhv8yttbWXwFD/F01JdIg=";
+  buildAndTestSubdir = "any2nix-gui";
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+  buildInputs = [
+    gtk4
+    gtksourceview5
+    libadwaita
+  ];
+  postInstall = ''
+    install -Dm644 any2nix-gui/data/dev.gs-101.any2nix.desktop $out/share/applications/dev.gs-101.any2nix.desktop
+    install -Dm644 any2nix-gui/assets/img/any2nix.svg $out/share/icons/hicolor/scalable/apps/dev.gs-101.any2nix.svg
+  '';
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "Graphical interface for translating from various formats to Nix.";
+    homepage = "https://github.com/gbr-ufs/any2nix";
+    changelog = "https://github.com/gbr-ufs/any2nix/raw/${finalAttrs.pname}-v${finalAttrs.version}/${finalAttrs.pname}/CHANGELOG.md";
+    license = with lib.licenses; [
+      gpl3Plus
+    ];
+    mainProgram = "any2nix-gui";
+    maintainers = with lib.maintainers; [
+      gbr-ufs
+    ];
+  };
+})
