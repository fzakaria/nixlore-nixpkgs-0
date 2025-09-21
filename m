From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cargo-auditable: 0.6.5 -> 0.7.0
Date: Sun, 21 Sep 2025 21:14:38 +0000
Message-ID: <445070.patch.de074e602fe5@nixpkgs.nixlore.dev>
In-Reply-To: <445070@nixpkgs.nixlore.dev>
References: <445070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445070/commits/de074e602fe517bbd40f2e248f2a64f68f2ab0f7
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/rust/cargo-auditable.nix           | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/rust/cargo-auditable.nix b/pkgs/development/compilers/rust/cargo-auditable.nix
index 37728f81d5b3..480006bc79f5 100644
--- a/pkgs/development/compilers/rust/cargo-auditable.nix
+++ b/pkgs/development/compilers/rust/cargo-auditable.nix
@@ -10,23 +10,31 @@
 let
   args = rec {
     pname = "cargo-auditable";
-    version = "0.6.5";
+    version = "0.7.0";
 
     src = fetchFromGitHub {
       owner = "rust-secure-code";
       repo = "cargo-auditable";
-      rev = "v${version}";
-      sha256 = "sha256-zjv2/qZM0vRyz45DeKRtPHaamv2iLtjpSedVTEXeDr8=";
+      tag = "v${version}";
+      hash = "sha256-hFdG3LEPhk1UqlmWwFaHs9d2xyl6edb4WfOYgcE9/8I=";
     };
 
     cargoDeps = rustPlatform.fetchCargoVendor {
       inherit pname version src;
-      hash = "sha256-oTPGmoGlNfPVZ6qha/oXyPJp94fT2cNlVggbIGHf2bc=";
+      hash = "sha256-2dAlo+5rwzU2DxsbjBfri/lF6NFIvNeY7gx8we/5aQs=";
     };
 
     checkFlags = [
       # requires wasm32-unknown-unknown target
       "--skip=test_wasm"
+      # Fails starting from 0.6.6 due to rustc argument parsing changes
+      # (pico-args eq-separator feature or --emit flag handling).
+      "--skip=test_self_hosting"
+      # Fails starting from 0.7.0 when the test runs with sbom=true.
+      # The test sets CARGO_BUILD_SBOM=true which propagates to nested cargo builds.
+      # Nested builds try to use `-Z sbom`, but stable Cargo doesn't support this flag.
+      # (RUSTC_BOOTSTRAP=1 only affects rustc, not Cargo's -Z flags)
+      "--skip=test_proc_macro"
     ];
 
     meta = with lib; {
