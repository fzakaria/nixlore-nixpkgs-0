From: "Ra77a3l3-jar" <raffaelemeo77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] steelix: init at 25.07-unstable-2026-03-01
Date: Sun, 22 Feb 2026 15:42:24 +0000
Message-ID: <493073.patch.cfd9484d38b6@nixpkgs.nixlore.dev>
In-Reply-To: <493073@nixpkgs.nixlore.dev>
References: <493073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493073/commits/cfd9484d38b67f8bc47c7c2399b473a0dd99340e
X-GitHub-Login: Ra77a3l3-jar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steelix/package.nix | 61 +++++++++++++++++++++++++++++
 pkgs/by-name/st/steelix/update.sh   |  9 +++++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/st/steelix/package.nix
 create mode 100755 pkgs/by-name/st/steelix/update.sh

diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix
new file mode 100644
index 000000000000..644e4c2da6fb
--- /dev/null
+++ b/pkgs/by-name/st/steelix/package.nix
@@ -0,0 +1,61 @@
+{
+  fetchFromGitHub,
+  helix,
+  installShellFiles,
+  lib,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "steelix";
+  version = "25.07-unstable-2026-03-01";
+
+  src = fetchFromGitHub {
+    owner = "mattwparas";
+    repo = "helix";
+    rev = "69d8222d17d42be19d4610f74c756d9e172cef68";
+    hash = "sha256-QQuflhLeN+1tH2g7ob1N+DSnQaWDsRk0YzyX69QIX1k=";
+  };
+
+  cargoHash = "sha256-Dx+82EutywNJohvfTgoIQ3B6f2wQS9MkFyOBzXqngXM=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # Don't use cargo xtask steel since it needs network access
+  cargoBuildFlags = [
+    "--package"
+    "helix-term"
+    "--features"
+    "steel,git"
+  ];
+
+  env = {
+    # Disable fetching and building of tree-sitter grammars in the helix-term build.rs
+    HELIX_DISABLE_AUTO_GRAMMAR_BUILD = "1";
+    # Use tree-sitter grammars and runtime from the helix package
+    HELIX_DEFAULT_RUNTIME = helix.runtime;
+  };
+
+  postInstall = ''
+    installShellCompletion contrib/completion/hx.{bash,fish,zsh}
+    mkdir -p $out/share/{applications,icons/hicolor/256x256/apps}
+    cp contrib/Helix.desktop $out/share/applications
+    cp contrib/helix.png $out/share/icons/hicolor/256x256/apps
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Helix editor with Steel (Scheme) scripting support";
+    longDescription = ''
+      Steelix is a fork of the Helix text editor with Steel (Scheme) scripting support.
+    '';
+    homepage = "https://github.com/mattwparas/helix";
+    changelog = "https://github.com/mattwparas/helix/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mpl20;
+    mainProgram = "hx";
+    maintainers = with lib.maintainers; [
+      Ra77a3l3-jar
+    ];
+  };
+})
diff --git a/pkgs/by-name/st/steelix/update.sh b/pkgs/by-name/st/steelix/update.sh
new file mode 100755
index 000000000000..fe5bbef15cd9
--- /dev/null
+++ b/pkgs/by-name/st/steelix/update.sh
@@ -0,0 +1,9 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update
+
+set -euo pipefail
+
+echo "Updating steelix source to the latest commit from steel-event-system branch..."
+nix-update steelix --version=branch=steel-event-system
+
+echo "Done!"
