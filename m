From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zellij: rename package file name
Date: Thu, 04 Jun 2026 17:13:56 +0000
Message-ID: <528039.patch.518203979bae@nixpkgs.nixlore.dev>
In-Reply-To: <528039@nixpkgs.nixlore.dev>
References: <528039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528039/commits/518203979bae92e52576510b62d328e06bb5d53f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Separated into a separate commit for easier reviewing and `git blame`

(cherry picked from commit 37ac128b2b153ce84c936a344f6bef2bfe44a28a)
---
 pkgs/by-name/ze/zellij/package.nix   | 96 ----------------------------
 pkgs/by-name/ze/zellij/unwrapped.nix | 96 ++++++++++++++++++++++++++++
 2 files changed, 96 insertions(+), 96 deletions(-)
 delete mode 100644 pkgs/by-name/ze/zellij/package.nix
 create mode 100644 pkgs/by-name/ze/zellij/unwrapped.nix

diff --git a/pkgs/by-name/ze/zellij/package.nix b/pkgs/by-name/ze/zellij/package.nix
deleted file mode 100644
index 06ef857d59ba..000000000000
--- a/pkgs/by-name/ze/zellij/package.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  mandown,
-  installShellFiles,
-  pkg-config,
-  curl,
-  openssl,
-  writableTmpDirAsHomeHook,
-  versionCheckHook,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "zellij";
-  version = "0.44.3";
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "zellij-org";
-    repo = "zellij";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-r8GAOiau4CZPVotFmsBQJOvEu+t0Bu9UCYAOs18i3Kg=";
-  };
-
-  # Remove the `vendored_curl` feature in order to link against the libcurl from nixpkgs instead of
-  # the vendored one
-  postPatch = ''
-    substituteInPlace Cargo.toml \
-      --replace-fail ', "vendored_curl"' ""
-  '';
-
-  cargoHash = "sha256-966FpfSsF9I10SrYe3+YNsfM2kLLv+gd0/Aw8vLp4Lk=";
-
-  env.OPENSSL_NO_VENDOR = 1;
-
-  nativeBuildInputs = [
-    mandown
-    installShellFiles
-    pkg-config
-    (lib.getDev curl)
-  ];
-
-  buildInputs = [
-    curl
-    openssl
-  ];
-
-  nativeCheckInputs = [
-    writableTmpDirAsHomeHook
-  ];
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-
-  # Ensure that we don't vendor curl, but instead link against the libcurl from nixpkgs
-  installCheckPhase = lib.optionalString (stdenv.hostPlatform.libc == "glibc") ''
-    runHook preInstallCheck
-
-    ldd "$out/bin/zellij" | grep libcurl.so
-
-    runHook postInstallCheck
-  '';
-
-  postInstall = ''
-    mandown docs/MANPAGE.md > zellij.1
-    installManPage zellij.1
-  ''
-  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd $pname \
-      --bash <($out/bin/zellij setup --generate-completion bash) \
-      --fish <($out/bin/zellij setup --generate-completion fish) \
-      --zsh <($out/bin/zellij setup --generate-completion zsh)
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Terminal workspace with batteries included";
-    homepage = "https://zellij.dev/";
-    changelog = "https://github.com/zellij-org/zellij/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [
-      therealansh
-      _0x4A6F
-      abbe
-      matthiasbeyer
-      ryan4yin
-    ];
-    mainProgram = "zellij";
-  };
-})
diff --git a/pkgs/by-name/ze/zellij/unwrapped.nix b/pkgs/by-name/ze/zellij/unwrapped.nix
new file mode 100644
index 000000000000..06ef857d59ba
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/unwrapped.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  mandown,
+  installShellFiles,
+  pkg-config,
+  curl,
+  openssl,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zellij";
+  version = "0.44.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "zellij-org";
+    repo = "zellij";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r8GAOiau4CZPVotFmsBQJOvEu+t0Bu9UCYAOs18i3Kg=";
+  };
+
+  # Remove the `vendored_curl` feature in order to link against the libcurl from nixpkgs instead of
+  # the vendored one
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail ', "vendored_curl"' ""
+  '';
+
+  cargoHash = "sha256-966FpfSsF9I10SrYe3+YNsfM2kLLv+gd0/Aw8vLp4Lk=";
+
+  env.OPENSSL_NO_VENDOR = 1;
+
+  nativeBuildInputs = [
+    mandown
+    installShellFiles
+    pkg-config
+    (lib.getDev curl)
+  ];
+
+  buildInputs = [
+    curl
+    openssl
+  ];
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  # Ensure that we don't vendor curl, but instead link against the libcurl from nixpkgs
+  installCheckPhase = lib.optionalString (stdenv.hostPlatform.libc == "glibc") ''
+    runHook preInstallCheck
+
+    ldd "$out/bin/zellij" | grep libcurl.so
+
+    runHook postInstallCheck
+  '';
+
+  postInstall = ''
+    mandown docs/MANPAGE.md > zellij.1
+    installManPage zellij.1
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd $pname \
+      --bash <($out/bin/zellij setup --generate-completion bash) \
+      --fish <($out/bin/zellij setup --generate-completion fish) \
+      --zsh <($out/bin/zellij setup --generate-completion zsh)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal workspace with batteries included";
+    homepage = "https://zellij.dev/";
+    changelog = "https://github.com/zellij-org/zellij/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [
+      therealansh
+      _0x4A6F
+      abbe
+      matthiasbeyer
+      ryan4yin
+    ];
+    mainProgram = "zellij";
+  };
+})
