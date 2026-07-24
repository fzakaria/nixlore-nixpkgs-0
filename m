From: "immanuwell" <pchpr.00@list.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] droast: init at 1.8.0
Date: Fri, 24 Jul 2026 18:50:56 +0000
Message-ID: <545343.patch.c412d4c4a674@nixpkgs.nixlore.dev>
In-Reply-To: <545343@nixpkgs.nixlore.dev>
References: <545343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545343/commits/c412d4c4a674b7e1f65aea75a6e7328d1d4a3ace
X-GitHub-Login: immanuwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/droast/package.nix | 40 ++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/dr/droast/package.nix

diff --git a/pkgs/by-name/dr/droast/package.nix b/pkgs/by-name/dr/droast/package.nix
new file mode 100644
index 000000000000..fc0803c215df
--- /dev/null
+++ b/pkgs/by-name/dr/droast/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "droast";
+  version = "1.8.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "immanuwell";
+    repo = "dockerfile-roast";
+    tag = finalAttrs.version;
+    hash = "sha256-9vk3GM/mPt79+gytKIZczQC6LqhDYWwSAIHBGIrBv3g=";
+  };
+
+  cargoHash = "sha256-tPLeZwban3tCw8XeBItpWjoavTA4vprY9vnaDjG25VA=";
+
+  # Some CLI tests require the source tree to be a Git checkout, which is not
+  # available from the release archive used by fetchFromGitHub.
+  doCheck = false;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Opinionated Dockerfile linter";
+    homepage = "https://github.com/immanuwell/dockerfile-roast";
+    changelog = "https://github.com/immanuwell/dockerfile-roast/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.immanuwell ];
+    mainProgram = "droast";
+  };
+})
