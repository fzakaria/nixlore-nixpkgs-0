From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glues: init at 0.8.1
Date: Sat, 04 Oct 2025 10:59:48 +0000
Message-ID: <448516.patch.ecab07191806@nixpkgs.nixlore.dev>
In-Reply-To: <448516@nixpkgs.nixlore.dev>
References: <448516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448516/commits/ecab07191806c1a12e3efe9b7641cfc63f63a6a1
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glues/package.nix | 42 +++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/gl/glues/package.nix

diff --git a/pkgs/by-name/gl/glues/package.nix b/pkgs/by-name/gl/glues/package.nix
new file mode 100644
index 000000000000..f1444d24f5c8
--- /dev/null
+++ b/pkgs/by-name/gl/glues/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  openssl,
+  pkg-config,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "glues";
+  version = "0.8.1";
+
+  src = fetchFromGitHub {
+    owner = "gluesql";
+    repo = "glues";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2GCFn0TiWZ2xtxfBHq17UoLBxqsCFWa9YnzWJTUd9Z8=";
+  };
+
+  cargoHash = "sha256-Vw7AtM8I7tH9WAHsZmi8Igb/dPT+4z/Hn9cOGlNBCfs=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "Vim-inspired TUI note-taking app with multi-backend storage — privacy-focused";
+    homepage = "https://gluesql.org/glues/";
+    downloadPage = "https://github.com/gluesql/glues";
+    changelog = "https://github.com/gluesql/glues/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "glues";
+  };
+})
