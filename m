From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stellar-core: 27.1.0 -> 28.0.1
Date: Fri, 21 Aug 2026 13:59:35 +0000
Message-ID: <555071.patch.4635afca5918@nixpkgs.nixlore.dev>
In-Reply-To: <555071@nixpkgs.nixlore.dev>
References: <555071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555071/commits/4635afca59183fd1eada61aab5dcd4adbeeb4d35
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor (GPT-5.6 Sol)
---
 pkgs/by-name/st/stellar-core/package.nix | 33 +++++++++++++++++++++---
 1 file changed, 30 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stellar-core/package.nix b/pkgs/by-name/st/stellar-core/package.nix
index 8131d0674dc7..85c745473688 100644
--- a/pkgs/by-name/st/stellar-core/package.nix
+++ b/pkgs/by-name/st/stellar-core/package.nix
@@ -49,13 +49,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stellar-core";
-  version = "27.1.0";
+  version = "28.0.1";
 
   src = fetchFromGitHub {
     owner = "stellar";
     repo = "stellar-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EXtfkjNOl3Loml7GXWYE8hh/IqItqA677YEh0Ve6dOI=";
+    hash = "sha256-yRwUwk0CNIQlPEKitXCjuF47qm8BFt9EYJXUfx28bMs=";
     fetchSubmodules = true;
   };
 
@@ -69,10 +69,11 @@ stdenv.mkDerivation (finalAttrs: {
         p25 = "sha256-9NhnB3bDQI1FLmr0zTYTjEYl8V8KteWbMefWObLDB/A=";
         p26 = "sha256-OxkiWTzNtmYxB64OtLUwghAkcT//SnMZVfUXynFg2Bg=";
         p27 = "sha256-KcsyPBJLUOwRAtp95IYFiZZNMi1xWmYW7XXG+bMucmY=";
+        p28 = "sha256-SGA69mE0VZSumZKOBcZqvzYtZRkFVSIMHFI5R9xcTWE=";
       };
       mainCargoDeps = rustPlatform.fetchCargoVendor {
         inherit (finalAttrs) src;
-        hash = "sha256-8seehYc2W0lvW9WPewPHC3cLR9Lgj2qCib/EXK0gwVA=";
+        hash = "sha256-7gU7vtYMOXX4qf3PkqriAxANhV3vraF71WMj/sS83ak=";
       };
       sorobanCargoDeps = lib.mapAttrs (
         protocol: hash:
@@ -120,6 +121,18 @@ stdenv.mkDerivation (finalAttrs: {
         }
       }
     done
+
+    # Git dependencies do not include Cargo's published-crate VCS metadata.
+    # Recreate it so crate-git-revision can provide GIT_REVISION.
+    for crate in "$cargoDepsCopy"/source-git-*/stellar-xdr-*; do
+      version="$(basename "$crate")"
+      version="''${version#stellar-xdr-}"
+      xdrRevision="$(rg -U -o -r '$1' \
+        "name = \"stellar-xdr\"\nversion = \"$version\"\nsource = \"git\\+https://github.com/stellar/rs-stellar-xdr[^\"]*#([0-9a-f]{40})\"" \
+        Cargo.lock)"
+      test -n "$xdrRevision"
+      printf '{"git":{"sha1":"%s"}}\n' "$xdrRevision" > "$crate/.cargo_vcs_info.json"
+    done
   '';
 
   strictDeps = true;
@@ -146,7 +159,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  # Build the large Rust crate separately to avoid its peak memory use
+  # overlapping with parallel C++ compilation. On aarch64, the release
+  # profile's fat LTO and single codegen unit also exceed typical builder limits.
+  preBuild =
+    lib.optionalString stdenv.hostPlatform.isAarch64 ''
+      export CARGO_PROFILE_RELEASE_LTO=off
+      export CARGO_PROFILE_RELEASE_CODEGEN_UNITS=16
+    ''
+    + ''
+      make -C src -j"$NIX_BUILD_CORES" ../target/release/librust_stellar_core.a
+    '';
+
   doCheck = true;
+  # The standalone consensus test binds to localhost.
+  __darwinAllowLocalNetworking = true;
 
   preConfigure = ''
     # Due to https://github.com/NixOS/nixpkgs/issues/8567 we cannot rely on
