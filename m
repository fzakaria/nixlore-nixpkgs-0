From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pigma: init at 0.3.0
Date: Fri, 27 Nov 2026 02:47:06 +0000
Message-ID: <593947.patch.7086b2fa03f0@nixpkgs.nixlore.dev>
In-Reply-To: <593947@nixpkgs.nixlore.dev>
References: <593947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593947/commits/7086b2fa03f0b5f40786fc355ceaf4440b10e02e
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex, GPT-6
---
 pkgs/by-name/pi/pigma/package.nix             | 68 +++++++++++++++++++
 .../pi/pigma/test-rustls-provider.patch       |  8 +++
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/pi/pigma/package.nix
 create mode 100644 pkgs/by-name/pi/pigma/test-rustls-provider.patch

diff --git a/pkgs/by-name/pi/pigma/package.nix b/pkgs/by-name/pi/pigma/package.nix
new file mode 100644
index 000000000000..e70e26671e6e
--- /dev/null
+++ b/pkgs/by-name/pi/pigma/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  pkg-config,
+  alsa-lib,
+  stdenv,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pigma";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "akirco";
+    repo = "pigma";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-uR6U85S11XnTojy1ZEdqc7bhmFNp6ac3028o0JuX5uU=";
+  };
+
+  cargoHash = "sha256-hwESsiv+qdpAbyvMsW1cZ3XeYJPj7CF86Tb9z2q8ng4=";
+
+  patches = [
+    # The upstream test creates a reqwest client without installing a Rustls provider.
+    ./test-rustls-provider.patch
+  ];
+
+  postPatch = ''
+    # Use the linker selected by stdenv instead of upstream's lld override.
+    rm .cargo/config.toml
+
+    # The binary and examples inherit dependencies used only by the library.
+    substituteInPlace Cargo.toml \
+      --replace-fail 'unused_crate_dependencies = "deny"' 'unused_crate_dependencies = "allow"'
+  '';
+
+  nativeBuildInputs = [ installShellFiles ] ++ lib.optional stdenv.hostPlatform.isLinux pkg-config;
+
+  buildInputs = lib.optional stdenv.hostPlatform.isLinux alsa-lib;
+
+  cargoTestFlags = [ "--workspace" ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd pigma \
+      --bash <($out/bin/pigma completions bash) \
+      --fish <($out/bin/pigma completions fish) \
+      --zsh <($out/bin/pigma completions zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal client for NetEase Cloud Music and local audio playback";
+    homepage = "https://github.com/akirco/pigma";
+    changelog = "https://github.com/akirco/pigma/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ NikoPit ];
+    mainProgram = "pigma";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/pi/pigma/test-rustls-provider.patch b/pkgs/by-name/pi/pigma/test-rustls-provider.patch
new file mode 100644
index 000000000000..dd4af0032bcf
--- /dev/null
+++ b/pkgs/by-name/pi/pigma/test-rustls-provider.patch
@@ -0,0 +1,8 @@
+--- a/crates/sonar/src/search.rs
++++ b/crates/sonar/src/search.rs
+@@ -692,5 +692,6 @@
+     fn score(name: &str, singer: &str, keyword: &str) -> f64 {
++        let _ = rustls::crypto::ring::default_provider().install_default();
+         let finder = SonarFinder::new(SearchConfig::default()).unwrap();
+         let query = SearchQuery::new(keyword);
+         finder.score_with(&song(name, singer), &SonarFinder::normalize_query(&query))
