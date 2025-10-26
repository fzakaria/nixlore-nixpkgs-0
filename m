From: "Michael van Straten" <michael@vanstraten.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bencher-cli: init at 0.5.6; Fixes #390884
Date: Sun, 26 Oct 2025 16:10:58 +0000
Message-ID: <455920.patch.ee7b29bb76b1@nixpkgs.nixlore.dev>
In-Reply-To: <455920@nixpkgs.nixlore.dev>
References: <455920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455920/commits/ee7b29bb76b1547d33a5c644c8ae9ac672d0cf4e
X-GitHub-Login: michaelvanstraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bencher is a suite of continuous benchmarking tools.

The release notes can be found here:

https://github.com/bencherdev/bencher/releases/tag/v0.5.6
---
 pkgs/by-name/be/bencher-cli/package.nix | 52 +++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/be/bencher-cli/package.nix

diff --git a/pkgs/by-name/be/bencher-cli/package.nix b/pkgs/by-name/be/bencher-cli/package.nix
new file mode 100644
index 000000000000..4744887ae48d
--- /dev/null
+++ b/pkgs/by-name/be/bencher-cli/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bencher-cli";
+  version = "v0.5.6";
+
+  src = fetchFromGitHub {
+    owner = "bencherdev";
+    repo = "bencher";
+    tag = finalAttrs.version;
+    hash = "sha256-iv0BScnDYVtkMnvGv3JysamuOANRNpvY8+ZC32aa2iA=";
+  };
+
+  cargoHash = "sha256-9Uf2XvBjZUudrfrLQCu4lCsGLx1zUz95nkNrMHTekm8=";
+
+  cargoBuildFlags = [
+    "--package"
+    "bencher_cli"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  # The default features include `plus` which has a custom license
+  buildNoDefaultFeatures = true;
+
+  postPatch = ''
+    # Remove mold linker configuration which is not available in the Nix build environment
+    rm -f .cargo/config.toml
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Bencher CLI";
+    longDescription = ''
+      Bencher is a suite of continuous benchmarking tools.
+    '';
+    homepage = "https://bencher.dev/";
+    changelog = "https://github.com/bencherdev/bencher/blob/${finalAttrs.version}/services/console/src/chunks/docs-reference/changelog/en/changelog.mdx";
+    license = [
+      lib.licenses.mit
+      lib.licenses.asl20
+    ];
+    maintainers = with lib.maintainers; [ michaelvanstraten ];
+    mainProgram = "bencher";
+    platforms = lib.platforms.all;
+  };
+})
