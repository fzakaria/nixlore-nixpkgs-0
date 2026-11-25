From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upki: 1.0.3 -> 1.0.4
Date: Wed, 25 Nov 2026 20:18:35 +0000
Message-ID: <593262.patch.72775a0eeca1@nixpkgs.nixlore.dev>
In-Reply-To: <593262@nixpkgs.nixlore.dev>
References: <593262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593262/commits/72775a0eeca133501740dbde346ce64c9df71173
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates upki from 1.0.3 to 1.0.4, the latest available release.
See the upstream release notes for more information:

  https://github.com/rustls/upki/releases/tag/v1.0.4

(cherry picked from commit 58474fa5b8f919a405b62e499c7934a35ffe2a7c)
---
 pkgs/by-name/up/upki/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix
index 69d989c4a111..1a17f3d2fdc4 100644
--- a/pkgs/by-name/up/upki/package.nix
+++ b/pkgs/by-name/up/upki/package.nix
@@ -18,17 +18,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "upki";
-  version = "1.0.3";
+  version = "1.0.4";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustls";
     repo = "upki";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aHZY4RmvlxspaepkT2hwOmi4BGk6aVfbaDDGBE4OhxM=";
+    hash = "sha256-pFrk/TcJ6AjqZ8NbyIdF5e+wesl8TXEUPsNCigKPJ3M=";
   };
 
-  cargoHash = "sha256-ZtrJ1JdOYXKgx5gk6DtIW/L7ik+AFnL22UGaPSl/IrQ=";
+  cargoHash = "sha256-vCiZTh5Xd/0EXhOlPn+CeqxX7flt4IehPL1NqUmWCyY=";
 
   cargoBuildFlags = [
     "--package=upki-cli"
@@ -61,11 +61,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --target=${stdenv.hostPlatform.rust.rustcTarget}
   '';
 
-  preCheck = ''
-    # fetch_with_stale_local_manifest sets its local cache mtime to 1970-01-02.
-    # Make the server fixture newer than that cache.
-    touch -d @172800 upki-cli/tests/data/typical/revocation/manifest.json
-  '';
+  # These upstream packaging tests require systemd tools and we aren't
+  # using the checked systemd units at this time.
+  checkFlags = [
+    "--skip=systemd_units_verify"
+    "--skip=sysusers_configuration_verifies"
+  ];
 
   postInstall = ''
     ${buildPackages.rust.envVars.setEnv} cargo cinstall --release --frozen \
