From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] upki: 1.0.0-beta.3 -> 1.0.1
Date: Sun, 18 Oct 2026 15:55:09 +0000
Message-ID: <575646.patch.da4928697840@nixpkgs.nixlore.dev>
In-Reply-To: <575646@nixpkgs.nixlore.dev>
References: <575646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575646/commits/da4928697840eb7d062156dfa5928a4a15692933
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates upki from 1.0.0-beta.3 to 1.0.1, the latest available release.

One new preCheck is required to prevent the
fetch_with_stale_local_manifest unit test from failing in the nix build
environment due to assumptions about test fixture data dates relative to
local cache mtime.
---
 pkgs/by-name/up/upki/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix
index 98d7ef791f5f..587385fd14ed 100644
--- a/pkgs/by-name/up/upki/package.nix
+++ b/pkgs/by-name/up/upki/package.nix
@@ -17,17 +17,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "upki";
-  version = "1.0.0-beta.3";
+  version = "1.0.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustls";
     repo = "upki";
-    tag = "upki-${finalAttrs.version}";
-    hash = "sha256-GZkXxidIjG76yIzAcMRsRorMVYpImFN5Q2pe2YgiEUs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rEGFhMWnFOBSaWpEY9/HJGxJK7OSAb+yPNWuNgTJ768=";
   };
 
-  cargoHash = "sha256-/z11KuGP3A3fh/Jk2Kx26x7okh6brHs+t/XC7BuPgcA=";
+  cargoHash = "sha256-5eecMFTVq1scGAw9DEXEYz/89Qe9dVBymyJmKgYfoqg=";
 
   cargoBuildFlags = [
     "--package=upki-cli"
@@ -57,6 +57,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --target=${stdenv.hostPlatform.rust.rustcTarget}
   '';
 
+  preCheck = ''
+    # fetch_with_stale_local_manifest sets its local cache mtime to 1970-01-02.
+    # Make the server fixture newer than that cache.
+    touch -d @172800 upki-cli/tests/data/typical/revocation/manifest.json
+  '';
+
   postInstall = ''
     ${buildPackages.rust.envVars.setEnv} cargo cinstall --release --frozen \
       --package=upki \
