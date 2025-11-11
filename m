From: "Chris Wells" <chris@mathematicaster.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cooklang-chef: init at version 0.10.2
Date: Tue, 11 Nov 2025 20:25:17 +0000
Message-ID: <460760.patch.42125cb264e2@nixpkgs.nixlore.dev>
In-Reply-To: <460760@nixpkgs.nixlore.dev>
References: <460760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460760/commits/42125cb264e2cfd3004b36cf86e79d5d586d8da8
X-GitHub-Login: the-mathematicaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cooklang-chef/package.nix | 48 +++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/co/cooklang-chef/package.nix

diff --git a/pkgs/by-name/co/cooklang-chef/package.nix b/pkgs/by-name/co/cooklang-chef/package.nix
new file mode 100644
index 000000000000..c904745edf86
--- /dev/null
+++ b/pkgs/by-name/co/cooklang-chef/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  installShellFiles,
+  writableTmpDirAsHomeHook,
+  gitUpdater,
+  withWebserver ? true,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "cooklang-chef";
+  version = "0.10.2";
+
+  src = fetchFromGitHub {
+    owner = "Zheoni";
+    repo = "cooklang-chef";
+    tag = "v${version}";
+    hash = "sha256-0Cu1fkcD8l1oea35eTv+FHwqRZxIYOCy5ytkJmSTLZc=";
+  };
+
+  cargoHash = "sha256-aTIOmO6kICQgUqiA8Pjq+sfWgaObWFw4y1l1is0HTAI=";
+
+  # optionally disable the webserver
+  buildNoDefaultFeatures = !withWebserver;
+
+  nativeBuildInputs = [
+    installShellFiles
+    writableTmpDirAsHomeHook
+  ];
+
+  postInstall = ''
+    for s in bash fish zsh; do
+      installShellCompletion --cmd chef --$s <($out/bin/chef generate-completions $s)
+    done
+  '';
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    homepage = "https://github.com/Zheoni/cooklang-chef";
+    description = "CLI to manage cooklang recipes with extensions";
+    changelog = "https://github.com/Zheoni/cooklang-chef/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    mainProgram = "chef";
+    maintainers = [ lib.maintainers.mathematicaster ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
