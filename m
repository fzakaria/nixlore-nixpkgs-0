From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pugio: init at 0.1.4
Date: Sun, 23 Nov 2025 11:37:56 +0000
Message-ID: <464238.patch.d8a1922cd42f@nixpkgs.nixlore.dev>
In-Reply-To: <464238@nixpkgs.nixlore.dev>
References: <464238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464238/commits/d8a1922cd42f85125d19ab1e825c4fc6e2bff839
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pugio/package.nix | 50 +++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/pu/pugio/package.nix

diff --git a/pkgs/by-name/pu/pugio/package.nix b/pkgs/by-name/pu/pugio/package.nix
new file mode 100644
index 000000000000..621780fbce9e
--- /dev/null
+++ b/pkgs/by-name/pu/pugio/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  graphviz,
+  cargo-bloat,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pugio";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "my4ng";
+    repo = "pugio";
+    tag = finalAttrs.version;
+    hash = "sha256-lWiveZugZUf4xvQa2c6j6voe5wlWNl+pljD6MlImQoY=";
+  };
+
+  cargoHash = "sha256-oAC+GweB4rj1zYcUQj3DfxM4ZE4sGfI+JTKeNXN0rRE=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postFixup = ''
+    wrapProgram $out/bin/${finalAttrs.meta.mainProgram} --prefix PATH : ${
+      lib.makeBinPath [
+        cargo-bloat
+        graphviz
+      ]
+    }
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Graph visualisation tool for Rust to estimate and present the binary size contributions of a crate and its dependencies";
+    homepage = "https://github.com/my4ng/pugio";
+    changelog = "https://github.com/my4ng/pugio/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.bsd2Patent;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "pugio";
+  };
+})
