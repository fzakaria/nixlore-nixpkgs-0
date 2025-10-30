From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commit-lsp: init at 0.2.1
Date: Thu, 30 Oct 2025 18:47:45 +0000
Message-ID: <457061.patch.0fd14cf34cde@nixpkgs.nixlore.dev>
In-Reply-To: <457061@nixpkgs.nixlore.dev>
References: <457061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457061/commits/0fd14cf34cdecc190fec0fe3fdb16a9a2821f357
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commit-lsp/package.nix | 47 ++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/co/commit-lsp/package.nix

diff --git a/pkgs/by-name/co/commit-lsp/package.nix b/pkgs/by-name/co/commit-lsp/package.nix
new file mode 100644
index 000000000000..527433ff2c6a
--- /dev/null
+++ b/pkgs/by-name/co/commit-lsp/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "commit-lsp";
+  version = "0.2.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "texel-sensei";
+    repo = "commit-lsp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AuBojf0NGcKos7J2ACbl0LLKXsfaLbGoSvAifZPysi4=";
+  };
+
+  cargoHash = "sha256-u2Ts1az7+31jv8jKsSKmhxyhu5adLIe3WUjTzgZTMh0=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "LSP Server for providing linting and autocompletion inside of git commit messages";
+    homepage = "https://github.com/texel-sensei/commit-lsp";
+    changelog = "https://github.com/texel-sensei/commit-lsp/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "commit-lsp";
+    platforms = lib.platforms.unix;
+  };
+})
