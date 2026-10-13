From: "Tomasz Feliksik" <tomasz.feliksik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openlogi: fix darwin build with cargo-bundle 0.12
Date: Tue, 13 Oct 2026 19:34:44 +0000
Message-ID: <573733.patch.7c025f68bcf0@nixpkgs.nixlore.dev>
In-Reply-To: <573733@nixpkgs.nixlore.dev>
References: <573733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573733/commits/7c025f68bcf040f2e9dfd11b9dc277d434772464
X-GitHub-Login: tomasz-feliksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargo-bundle 0.12 (f497d94574fb) reads macOS settings only from a
[package.metadata.bundle.osx] table and rejects the flat osx_* keys
openlogi uses, failing installPhase with "unknown field
`osx_minimum_system_version`". Move both keys to the new table, keeping
the minimum macOS version and the openlogi:// URL scheme.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/openlogi/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/op/openlogi/package.nix b/pkgs/by-name/op/openlogi/package.nix
index 41143a9c5186..16908f2485a0 100644
--- a/pkgs/by-name/op/openlogi/package.nix
+++ b/pkgs/by-name/op/openlogi/package.nix
@@ -65,6 +65,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # EPERM before the binary runs. Strip it — tests don't need the bundle.
     substituteInPlace .cargo/config.toml \
       --replace-fail 'runner = "scripts/cargo-run-macos.sh"' ""
+  ''
+  # cargo-bundle 0.12 rejects the flat osx_* keys.
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace crates/openlogi-gui/Cargo.toml \
+      --replace-fail 'osx_minimum_system_version = "13.0"' "" \
+      --replace-fail 'osx_url_schemes = ["openlogi"]' ""
+    cat >> crates/openlogi-gui/Cargo.toml <<'EOF'
+
+    [package.metadata.bundle.osx]
+    minimum_system_version = "13.0"
+    url_schemes = ["openlogi"]
+    EOF
   '';
 
   nativeBuildInputs = [
