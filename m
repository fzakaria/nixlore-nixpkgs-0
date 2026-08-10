From: "Yusuf Raji" <raji.yusuf234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-bp: init at 0.6.1
Date: Mon, 10 Aug 2026 14:19:40 +0000
Message-ID: <551158.patch.119b15a45401@nixpkgs.nixlore.dev>
In-Reply-To: <551158@nixpkgs.nixlore.dev>
References: <551158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551158/commits/119b15a45401f3f3ab59426395d75480ef589a25
X-GitHub-Login: yusufraji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/by-name/ca/cargo-bp/package.nix | 61 ++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-bp/package.nix

diff --git a/pkgs/by-name/ca/cargo-bp/package.nix b/pkgs/by-name/ca/cargo-bp/package.nix
new file mode 100644
index 000000000000..8a40bdaacfcd
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-bp/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  rustPlatform,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  oniguruma,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cargo-bp";
+  version = "0.6.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "battery-pack-rs";
+    repo = "battery-pack";
+    tag = "cargo-bp-v${finalAttrs.version}";
+    hash = "sha256-9hfr0wF5m3rME0gHlZ50OHZzUPseS1rJsbGAwIRNcE8=";
+  };
+
+  cargoHash = "sha256-SxUKCYMqQLY3qWKoRLKfOV4qzfjUb9nD2y03Zmnn3nA=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [
+    oniguruma
+  ];
+
+  buildAndTestSubdir = "src/cargo-bp";
+
+  # Integration tests spawn cargo commands that fail in the Nix sandbox
+  doCheck = false;
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd cargo-bp \
+      --bash <($out/bin/cargo-bp bp completions bash) \
+      --zsh <($out/bin/cargo-bp bp completions zsh) \
+      --fish <($out/bin/cargo-bp bp completions fish)
+  '';
+
+  meta = {
+    description = "CLI for creating and managing battery packs (cargo bp)";
+    longDescription = ''
+      A battery pack bundles everything you need to get started in
+      an area: curated crates, documentation, examples, and templates.
+
+      Think of it like an addition to the standard library targeting
+      a particular use case, like building a CLI tool or web server.
+    '';
+    homepage = "https://github.com/battery-pack-rs/battery-pack";
+    changelog = "https://github.com/battery-pack-rs/battery-pack/releases/tag/cargo-bp-v${finalAttrs.version}";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ yusufraji ];
+    mainProgram = "cargo-bp";
+  };
+})
