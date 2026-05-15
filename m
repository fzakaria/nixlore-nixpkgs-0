From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pq-parquet: init at 1.0.8
Date: Fri, 15 May 2026 10:57:56 +0000
Message-ID: <520394.patch.451d1252f64f@nixpkgs.nixlore.dev>
In-Reply-To: <520394@nixpkgs.nixlore.dev>
References: <520394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520394/commits/451d1252f64f9abfcd60c2aad6c5dd098a51c46b
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pq/pq-parquet/package.nix | 53 ++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/pq/pq-parquet/package.nix

diff --git a/pkgs/by-name/pq/pq-parquet/package.nix b/pkgs/by-name/pq/pq-parquet/package.nix
new file mode 100644
index 000000000000..9b0a6cf102f0
--- /dev/null
+++ b/pkgs/by-name/pq/pq-parquet/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pq-parquet";
+  version = "1.0.8";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "OrlovEvgeny";
+    repo = "pq";
+    # tag = "v${finalAttrs.version}";
+    rev = "8703bc83def866bb3fe7d66f73b2713627a0fef4";
+    hash = "sha256-vfEXdRZGo1OQjrhsOJBGzTPMA0HMnblxLJyoSx586gU=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  cargoHash = "sha256-HTt36nq61By24aVy1zKAEsI08u1oHn9WCb1jDRQ41P4=";
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd pq \
+      --bash <($out/bin/pq completions bash) \
+      --fish <($out/bin/pq completions fish) \
+      --zsh <($out/bin/pq completions zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "The jq of Parquet";
+    homepage = "https://github.com/OrlovEvgeny/pq";
+    changelog = "https://github.com/OrlovEvgeny/pq/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
+    mainProgram = "pq";
+  };
+})
