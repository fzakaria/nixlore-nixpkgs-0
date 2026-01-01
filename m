From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] repeater: init at 0.1.10
Date: Thu, 01 Jan 2026 08:59:20 +0000
Message-ID: <475831.patch.ce0ec0621ea4@nixpkgs.nixlore.dev>
In-Reply-To: <475831@nixpkgs.nixlore.dev>
References: <475831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475831/commits/ce0ec0621ea457bb2ca0dd6b1fc56721b7311370
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/repeater/package.nix | 51 ++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/re/repeater/package.nix

diff --git a/pkgs/by-name/re/repeater/package.nix b/pkgs/by-name/re/repeater/package.nix
new file mode 100644
index 000000000000..bcf5caf6ee40
--- /dev/null
+++ b/pkgs/by-name/re/repeater/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "repeater";
+  version = "0.1.10";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "shaankhosla";
+    repo = "repeater";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8TWqY78w5cOirLnrBONiratAZQSQrYpp++5dXRlFlNo=";
+  };
+
+  cargoHash = "sha256-hngZ55o1YsnstBGjp8++9SsxwfUyu+X4YwZuzMupFTE=";
+
+  # Disable the daily GitHub release check and the upgrade prompt, which do
+  # not apply to a Nix installation.
+  postPatch = ''
+    substituteInPlace src/commands/check.rs \
+      --replace-fail 'check_version::{check_version, prompt_for_new_version}' \
+        'check_version::prompt_for_new_version' \
+      --replace-fail 'tokio::spawn(check_version(db.clone()))' \
+        'tokio::spawn(async { None })'
+  '';
+
+  # Tests in src/llm/secrets.rs point the same environment variable at
+  # different auth files and race when run in parallel.
+  dontUseCargoParallelTests = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Spaced repetition, in your terminal";
+    homepage = "https://github.com/shaankhosla/repeater";
+    changelog = "https://github.com/shaankhosla/repeater/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "repeater";
+  };
+})
