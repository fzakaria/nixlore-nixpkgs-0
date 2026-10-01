From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buzz-dev-mcp: init at 0.1.0-unstable-2026-10-03
Date: Thu, 01 Oct 2026 21:16:31 +0000
Message-ID: <569182.patch.13105178091a@nixpkgs.nixlore.dev>
In-Reply-To: <569182@nixpkgs.nixlore.dev>
References: <569182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569182/commits/13105178091aced194dd97942bea5576134afe08
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kleinbem <martin.kleinberger@gmail.com>
---
 .../fix-bip340-pubkey-validation.patch        | 44 ++++++++++++
 pkgs/by-name/bu/buzz-dev-mcp/package.nix      | 70 +++++++++++++++++++
 2 files changed, 114 insertions(+)
 create mode 100644 pkgs/by-name/bu/buzz-dev-mcp/fix-bip340-pubkey-validation.patch
 create mode 100644 pkgs/by-name/bu/buzz-dev-mcp/package.nix

diff --git a/pkgs/by-name/bu/buzz-dev-mcp/fix-bip340-pubkey-validation.patch b/pkgs/by-name/bu/buzz-dev-mcp/fix-bip340-pubkey-validation.patch
new file mode 100644
index 000000000000..6f498e5369d4
--- /dev/null
+++ b/pkgs/by-name/bu/buzz-dev-mcp/fix-bip340-pubkey-validation.patch
@@ -0,0 +1,44 @@
+Upstream issue: https://github.com/block/buzz/issues/6175
+In nostr 0.44, PublicKey::from_hex only checks 32-byte hex decoding and does not
+validate curve points or BIP-340 validity unless .xonly() is called.
+
+--- a/crates/git-sign-nostr/src/lib.rs
++++ b/crates/git-sign-nostr/src/lib.rs
+@@ -1017,7 +1017,7 @@
+     let oa = load_auth_tag()?;
+     if let Some(ref oa_val) = oa {
+         // Owner pubkey must be a valid BIP-340 key
+-        if PublicKey::from_hex(&oa_val.0).is_err() {
++        if PublicKey::from_hex(&oa_val.0).and_then(|k| k.xonly()).is_err() {
+             return Err(Error::Fatal(
+                 "auth tag owner (oa[0]) is not a valid BIP-340 public key".to_string(),
+             ));
+@@ -1243,7 +1243,7 @@
+     let oa_result = if let Some(ref oa) = envelope.oa {
+         // Validate oa[0] is a valid BIP-340 public key. Per NIP-GS spec,
+         // an invalid owner pubkey is a structural error → ERRSIG.
+-        if PublicKey::from_hex(&oa.0).is_err() {
++        if PublicKey::from_hex(&oa.0).and_then(|k| k.xonly()).is_err() {
+             write_errsig(status, Some(&envelope.pk));
+             return Err(Error::VerifyFailed {
+                 pk: Some(envelope.pk),
+@@ -1420,7 +1420,8 @@
+         }
+ 
+         // Validate oa[0] is a valid BIP-340 x-only public key (not just hex)
+-        PublicKey::from_hex(owner)
++        PublicKey::from_hex(owner)
++            .and_then(|k| k.xonly())
+             .map_err(|e| format!("oa[0] is not a valid BIP-340 public key: {e}"))?;
+ 
+         // Signer must not be the owner (self-attestation is meaningless)
+@@ -2261,7 +2262,8 @@
+         if !is_lower_hex(&owner, 64) {
+             return Err("auth tag owner must be 64 lowercase hex chars".to_string());
+         }
+-        PublicKey::from_hex(&owner)
++        PublicKey::from_hex(&owner)
++            .and_then(|k| k.xonly())
+             .map_err(|e| format!("auth tag owner is not a valid BIP-340 key: {e}"))?;
+         if !is_lower_hex(&sig, 128) {
+             return Err("auth tag sig must be 128 lowercase hex chars".to_string());
diff --git a/pkgs/by-name/bu/buzz-dev-mcp/package.nix b/pkgs/by-name/bu/buzz-dev-mcp/package.nix
new file mode 100644
index 000000000000..a9e8536b3129
--- /dev/null
+++ b/pkgs/by-name/bu/buzz-dev-mcp/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  bash,
+  git,
+  makeWrapper,
+  ripgrep,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "buzz-dev-mcp";
+  version = "0.1.0-unstable-2026-10-03";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "block";
+    repo = "buzz";
+    rev = "e982f70fba29cdaa9a8378f118a0e498537bd8db";
+    hash = "sha256-P64V50KiTBwDmsEZDpF+MDWztpqog+SI6s5wL+b6YtI=";
+  };
+
+  cargoHash = "sha256-9EwiWYHgvjt2l8q/QhgTU9LzNVevS1jwoQA4pZG+GAA=";
+
+  patches = [
+    # Fix BIP-340 curve point validation under nostr 0.44 (upstream issue #6175)
+    ./fix-bip340-pubkey-validation.patch
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+  nativeCheckInputs = [
+    bash
+    git
+    ripgrep
+  ];
+
+  cargoBuildFlags = [ "--package=buzz-dev-mcp" ];
+  cargoTestFlags = [ "--package=buzz-dev-mcp" ];
+
+  preBuild = ''
+    # Remap transient Nix build paths for reproducible output.
+    export RUSTFLAGS="--remap-path-prefix=$NIX_BUILD_TOP=/build ''${RUSTFLAGS:-}"
+    export NIX_CFLAGS_COMPILE="-ffile-prefix-map=$NIX_BUILD_TOP=/build ''${NIX_CFLAGS_COMPILE:-}"
+  '';
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/buzz-dev-mcp \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          bash
+          git
+          ripgrep
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Model Context Protocol (MCP) server for Buzz developers and AI coding agents";
+    homepage = "https://github.com/block/buzz";
+    license = lib.licenses.asl20;
+    mainProgram = "buzz-dev-mcp";
+    maintainers = with lib.maintainers; [ kleinbem ];
+  };
+}
