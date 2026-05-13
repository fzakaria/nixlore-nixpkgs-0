From: "rachyandco" <alexis@nymtech.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nym: 2024.14-crunch-patched -> 2026.9-venaco
Date: Wed, 13 May 2026 20:14:03 +0000
Message-ID: <519899.patch.032fd2f44188@nixpkgs.nixlore.dev>
In-Reply-To: <519899@nixpkgs.nixlore.dev>
References: <519899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519899/commits/032fd2f44188b07b4bed677b3efd6922c97fa7f3
X-GitHub-Login: rachyandco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/nymtech/nym/releases/tag/nym-binaries-v2026.9-venaco

Skip ecash tests that require a live nyxd validator connection. They
panic in the Nix build sandbox where outbound network is unavailable:

  - ecash::tests::credential_tests::blind_sign_correct
  - ecash::tests::credential_tests::already_issued
  - ecash::tests::issued_ticketbooks::issued_ticketbooks_for
  - ecash::tests::issued_ticketbooks::issued_ticketbooks_challenge_commitment

Merge the two duplicate `env = { ... }` attribute sets into one. The
second was previously shadowing `SWAGGER_UI_DOWNLOAD_URL` and
`OPENSSL_NO_VENDOR` at evaluation.
---
 pkgs/by-name/ny/nym/package.nix | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ny/nym/package.nix b/pkgs/by-name/ny/nym/package.nix
index 4fb2360e3ba5..04758306f4d2 100644
--- a/pkgs/by-name/ny/nym/package.nix
+++ b/pkgs/by-name/ny/nym/package.nix
@@ -13,13 +13,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "nym";
-  version = "2024.14-crunch-patched";
+  version = "2026.9-venaco";
 
   src = fetchFromGitHub {
     owner = "nymtech";
     repo = "nym";
     tag = "nym-binaries-v${version}";
-    hash = "sha256-ze0N+Hg+jVFKaoreCrZUUA3cHGtUZFtxCh5RwTqOdsc=";
+    hash = "sha256-s3I4yfJfewJpMSqzHXmMFzvsfQAsVNZKzIroatpnfpA=";
   };
 
   swagger-ui = fetchurl {
@@ -27,11 +27,18 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-SBJE0IEgl7Efuu73n3HZQrFxYX+cn5UU5jrL4T5xzNw=";
   };
 
-  cargoHash = "sha256-51QdzV4eYnA+pC1b7TagSF1g+n67IvZw3euJyI3ZRtM=";
+  cargoHash = "sha256-ifdz+jZK9Hgezx4/Q9bDsOZOFynqE4GEFfIwXISuxp8=";
 
   env = {
     SWAGGER_UI_DOWNLOAD_URL = "file://${swagger-ui}";
     OPENSSL_NO_VENDOR = true;
+    VERGEN_BUILD_TIMESTAMP = "0";
+    VERGEN_BUILD_SEMVER = version;
+    VERGEN_GIT_COMMIT_TIMESTAMP = "0";
+    VERGEN_GIT_BRANCH = "master";
+    VERGEN_RUSTC_SEMVER = rustc.version;
+    VERGEN_RUSTC_CHANNEL = "stable";
+    VERGEN_CARGO_PROFILE = "release";
   };
 
   nativeBuildInputs = [
@@ -48,18 +55,12 @@ rustPlatform.buildRustPackage rec {
     rev-prefix = "nym-binaries-v";
   };
 
-  env = {
-    VERGEN_BUILD_TIMESTAMP = "0";
-    VERGEN_BUILD_SEMVER = version;
-    VERGEN_GIT_COMMIT_TIMESTAMP = "0";
-    VERGEN_GIT_BRANCH = "master";
-    VERGEN_RUSTC_SEMVER = rustc.version;
-    VERGEN_RUSTC_CHANNEL = "stable";
-    VERGEN_CARGO_PROFILE = "release";
-  };
-
   checkFlags = [
     "--skip=ping::http::tests::resolve_host_with_valid_hostname_returns_some"
+    "--skip=ecash::tests::credential_tests::blind_sign_correct"
+    "--skip=ecash::tests::credential_tests::already_issued"
+    "--skip=ecash::tests::issued_ticketbooks::issued_ticketbooks_for"
+    "--skip=ecash::tests::issued_ticketbooks::issued_ticketbooks_challenge_commitment"
   ];
 
   meta = {
