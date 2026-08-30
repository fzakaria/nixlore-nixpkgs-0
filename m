From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-if-email-exists: init at 0.11.7
Date: Sun, 30 Aug 2026 13:42:21 +0000
Message-ID: <558032.patch.75157248e25c@nixpkgs.nixlore.dev>
In-Reply-To: <558032@nixpkgs.nixlore.dev>
References: <558032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558032/commits/75157248e25cdc00385690e32e21846bfb3cddae
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ch/check-if-email-exists/package.nix      | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ch/check-if-email-exists/package.nix

diff --git a/pkgs/by-name/ch/check-if-email-exists/package.nix b/pkgs/by-name/ch/check-if-email-exists/package.nix
new file mode 100644
index 000000000000..f78daac02127
--- /dev/null
+++ b/pkgs/by-name/ch/check-if-email-exists/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  openssl,
+  pkg-config,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "check-if-email-exists";
+  version = "0.11.7";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "reacherhq";
+    repo = "check-if-email-exists";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KRnSTufgpmT6Yo+7NcaRARjtXOCwvbcXXX4or8YTmjo=";
+  };
+
+  cargoHash = "sha256-syuwY4qpnvWTXDZ6onnpFSmiEs1GCttSDtR5+vzuUDY=";
+
+  # upstream forgot to bump crate version
+  postPatch = ''
+    substituteInPlace cli/Cargo.toml \
+      --replace-fail 'version = "0.11.6"' 'version = "${finalAttrs.version}"'
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  env.OPENSSL_NO_VENDOR = 1;
+
+  # require network
+  checkFlags = [
+    "--skip=smtp::tests::should_timeout"
+    "--skip=tests::test_input_foo_bar_baz"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Check if an email address exists without sending any email";
+    homepage = "https://github.com/reacherhq/check-if-email-exists";
+    changelog = "https://github.com/reacherhq/check-if-email-exists/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ stepbrobd ];
+    mainProgram = "check_if_email_exists";
+  };
+})
