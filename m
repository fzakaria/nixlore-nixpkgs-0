From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-packager: init at 0.11.8
Date: Tue, 06 Oct 2026 16:03:14 +0000
Message-ID: <570929.patch.079e25763f0d@nixpkgs.nixlore.dev>
In-Reply-To: <570929@nixpkgs.nixlore.dev>
References: <570929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570929/commits/079e25763f0dc64acb8fc39cc1cec435b9eda728
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-packager/package.nix | 62 ++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-packager/package.nix

diff --git a/pkgs/by-name/ca/cargo-packager/package.nix b/pkgs/by-name/ca/cargo-packager/package.nix
new file mode 100644
index 000000000000..4de7a3692536
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-packager/package.nix
@@ -0,0 +1,62 @@
+{
+  fetchFromGitHub,
+  glib,
+  lib,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cargo-packager";
+  version = "0.11.8";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "crabnebula-dev";
+    repo = "cargo-packager";
+    tag = "cargo-packager-v${finalAttrs.version}";
+    hash = "sha256-D1jrcVzu8urlGFOn1VohOgTpgki9SfdV8IVVWBS78BA=";
+  };
+
+  cargoHash = "sha256-GDIJLaeFVM0RHLogN85XwwzdIDyGcgqv/q3whayhqPg=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ glib ];
+
+  cargoBuildFlags = [
+    "--package"
+    "cargo-packager"
+  ];
+
+  cargoTestFlags = [
+    "--package"
+    "cargo-packager"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "cargo-packager-v(.*)"
+    ];
+  };
+
+  meta = {
+    description = "Rust executable packager, bundler and updater";
+    homepage = "https://docs.crabnebula.dev/packager/";
+    changelog = "https://github.com/crabnebula-dev/cargo-packager/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    mainProgram = "cargo-packager";
+    maintainers = with lib.maintainers; [ EpicEric ];
+    platforms = lib.platforms.all;
+  };
+})
