From: "Dalton Caron" <dpcaron99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-nice-plug: init at 0.1.1
Date: Sun, 13 Sep 2026 23:05:36 +0000
Message-ID: <563032.patch.03a9a48dc4f0@nixpkgs.nixlore.dev>
In-Reply-To: <563032@nixpkgs.nixlore.dev>
References: <563032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563032/commits/03a9a48dc4f0a2ad3b4f08094f224e9c1cd58418
X-GitHub-Login: Dolphindalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo subcommand for compiling and bundling CLAP/VST3 audio plugins
written with the nice-plug framework. It is the equivalent of
nice-plug's `cargo xtask bundle` without needing an xtask crate in the
plugin workspace, and is normally obtained via `cargo install`, which
is not an option with a Nix-provided toolchain.

See https://codeberg.org/RustAudio/nice-plug/src/branch/main/crates/cargo-nice-plug

Assisted-by: Claude Code - Claude Opus 5
---
 pkgs/by-name/ca/cargo-nice-plug/package.nix | 30 +++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-nice-plug/package.nix

diff --git a/pkgs/by-name/ca/cargo-nice-plug/package.nix b/pkgs/by-name/ca/cargo-nice-plug/package.nix
new file mode 100644
index 000000000000..b0f3b19596b9
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-nice-plug/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "cargo-nice-plug";
+  version = "0.1.1";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-QHF9kP1EvSS27IibOddnQADWuXsRKWzvKCvr6kCALJo=";
+  };
+
+  cargoHash = "sha256-wT8ghI0rsoeieVY7C41pJcOrC3Lf/ewGtrGxe9bTBzw=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cargo subcommand for compiling and bundling nice-plug audio plugins";
+    homepage = "https://codeberg.org/RustAudio/nice-plug";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ dolphindalt ];
+    mainProgram = "cargo-nice-plug";
+  };
+})
