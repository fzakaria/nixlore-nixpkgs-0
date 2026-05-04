From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] motus: init at 0.4.0
Date: Mon, 04 May 2026 09:46:15 +0000
Message-ID: <516408.patch.8673085b0311@nixpkgs.nixlore.dev>
In-Reply-To: <516408@nixpkgs.nixlore.dev>
References: <516408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516408/commits/8673085b0311bbc2b7b37d53f89b170d883c4df9
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/motus/package.nix | 52 +++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/mo/motus/package.nix

diff --git a/pkgs/by-name/mo/motus/package.nix b/pkgs/by-name/mo/motus/package.nix
new file mode 100644
index 000000000000..62f652e17ce9
--- /dev/null
+++ b/pkgs/by-name/mo/motus/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+  stdenv,
+  libxcb,
+  versionCheckHook,
+  withClipboard ? true,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "motus";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "oleiade";
+    repo = "motus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lMNXg6YYTxAycxOiVtBGrSHpccLwerIQcY25K/NkqMo=";
+  };
+
+  cargoHash = "sha256-6MKEHnB2MJVB4cNvz3JYlhuzxhzsA+Pq5OkpLNoAEyU=";
+
+  buildAndTestSubdir = "crates/motus-cli";
+
+  # The CLI crate version was not bumped to match the v0.4.0 release tag:
+  # https://github.com/oleiade/motus/issues/58
+  postPatch = ''
+    substituteInPlace crates/motus-cli/src/main.rs \
+      --replace-fail '#[command(version = "0.3.1")]' '#[command(version = "${finalAttrs.version}")]'
+  '';
+
+  buildNoDefaultFeatures = !withClipboard;
+
+  buildInputs = lib.optionals (withClipboard && stdenv.hostPlatform.isLinux) [ libxcb ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Dead simple password generator";
+    homepage = "https://github.com/oleiade/motus";
+    changelog = "https://github.com/oleiade/motus/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ britter ];
+    mainProgram = "motus";
+  };
+})
