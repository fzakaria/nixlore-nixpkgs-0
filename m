From: "kernelstub" <kern@skuntir.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bigsift: init at 0.1.0
Date: Sun, 29 Nov 2026 05:30:51 +0000
Message-ID: <594893.patch.264462903135@nixpkgs.nixlore.dev>
In-Reply-To: <594893@nixpkgs.nixlore.dev>
References: <594893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594893/commits/264462903135e26945fe217f6f52e6c06d26ac97
X-GitHub-Login: kernelstub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/bi/bigsift/package.nix | 67 +++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/bi/bigsift/package.nix

diff --git a/pkgs/by-name/bi/bigsift/package.nix b/pkgs/by-name/bi/bigsift/package.nix
new file mode 100644
index 000000000000..82366296b9e2
--- /dev/null
+++ b/pkgs/by-name/bi/bigsift/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  pkg-config,
+  zstd,
+  stdenv,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bigsift";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kernelstub";
+    repo = "bigsift";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nDBEIUZ4zlyOaYc7RHXKw51fmzEzD9Z2MPV4DLjvS0I=";
+  };
+
+  cargoHash = "sha256-qJjeZEgykk2nV+Ma1vUNr0CkhAuMW1CAc7o+C9kRGsk=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [ zstd ];
+  env.ZSTD_SYS_USE_PKG_CONFIG = true;
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd bigsift \
+      --bash <($out/bin/bigsift --generate-completions bash) \
+      --zsh <($out/bin/bigsift --generate-completions zsh) \
+      --fish <($out/bin/bigsift --generate-completions fish)
+    $out/bin/bigsift --generate-man > bigsift.1
+    installManPage bigsift.1
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Parallel, memory-efficient grep built for very large files";
+    longDescription = ''
+      bigsift is a grep-like search tool that splits large files into
+      line-aligned chunks and searches them on every CPU core at once while
+      keeping output in file order. It supports regexes, literal and
+      multi-literal (Aho-Corasick) search, hex byte patterns with wildcards,
+      a byte mode for files without line breaks, context lines, JSON output,
+      gzip/zstd input and gitignore-aware directory search.
+    '';
+    homepage = "https://github.com/kernelstub/bigsift";
+    changelog = "https://github.com/kernelstub/bigsift/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kernelstub ];
+    mainProgram = "bigsift";
+    platforms = lib.platforms.unix;
+  };
+})
