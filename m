From: "Benoit de Chezelles" <benoit.dechezelles@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-cooldown: init at 0.3.4
Date: Mon, 03 Aug 2026 03:09:40 +0000
Message-ID: <548659.patch.ea61bc36d528@nixpkgs.nixlore.dev>
In-Reply-To: <548659@nixpkgs.nixlore.dev>
References: <548659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548659/commits/ea61bc36d5286e15efdf2e44a849facb2dc3b204
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode - Claude Sonnet 4.6
---
 pkgs/by-name/ca/cargo-cooldown/package.nix | 42 ++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-cooldown/package.nix

diff --git a/pkgs/by-name/ca/cargo-cooldown/package.nix b/pkgs/by-name/ca/cargo-cooldown/package.nix
new file mode 100644
index 000000000000..0787cd3e02fc
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-cooldown/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cargo-cooldown";
+  version = "0.3.4";
+  __structuredAttrs = true;
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-OpNrly+mSX/cYstewi/IbYOM/H5kQxu4U41Bqtnlu1c=";
+  };
+
+  cargoHash = "sha256-MQUr/twr2vbLgGhPavrVtnBbT4N5O0c2XFwL9+FGdqE=";
+
+  # Integration tests and some unit tests require network access (crates.io registry) which breaks
+  # in the Nix sandbox.
+  cargoTestFlags = [ "--bin=cargo-cooldown" ]; # Focus on binary tests, skip integration tests
+  checkFlags = [ "--skip=lockfile::tests" ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Cargo wrapper that enforces a cooldown window for freshly published registry crates for improved supply chain security";
+    mainProgram = "cargo-cooldown";
+    homepage = "https://github.com/dertin/cargo-cooldown";
+    changelog = "https://github.com/dertin/cargo-cooldown/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
+    maintainers = with lib.maintainers; [ bew ];
+  };
+})
