From: "Antonis Kotronakis" <mail@akotro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spacetimedb: 1.5.0 -> 1.10.0
Date: Thu, 27 Nov 2025 23:04:00 +0000
Message-ID: <465769.patch.0c3c79f621dd@nixpkgs.nixlore.dev>
In-Reply-To: <465769@nixpkgs.nixlore.dev>
References: <465769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465769/commits/0c3c79f621dd84634049a2ca350b7848c7a5f0e0
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spacetimedb/package.nix | 31 ++++++++++++++++++-------
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
index ddda40733761..6a7c9205c947 100644
--- a/pkgs/by-name/sp/spacetimedb/package.nix
+++ b/pkgs/by-name/sp/spacetimedb/package.nix
@@ -5,7 +5,7 @@
   rustPlatform,
   pkg-config,
   perl,
-  git,
+  openssl,
   versionCheckHook,
   librusty_v8 ? callPackage ./librusty_v8.nix {
     inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8;
@@ -13,33 +13,48 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spacetimedb";
-  version = "1.5.0";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "clockworklabs";
     repo = "spacetimedb";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-fUs3EdyOzUogEEhSOnpFrA1LeivEa/crmlhQcf2lGUE=";
+    rev = "1d576dc75ca066879f6d9ee4d156c5bce940bd31";
+    hash = "sha256-rqR4A7JpIgdTxjIvq4KNmvU3LMLUZS1AaLSQWVk+tdw=";
   };
 
-  cargoHash = "sha256-EWLfAyYN/U2kt03lmR8mVXc+j/DbjFat+RysNUt99QI=";
+  cargoHash = "sha256-FHzFxDnpQL0XSyTAfANsK60y8aOFQMkF4KZFdaspYEI=";
 
   nativeBuildInputs = [
     pkg-config
     perl
-    git
+  ];
+
+  buildInputs = [
+    openssl
   ];
 
   cargoBuildFlags = [ "-p spacetimedb-standalone -p spacetimedb-cli" ];
 
+  preCheck = ''
+    # server tests require home dir
+    export HOME=$(mktemp -d)
+  '';
+
   checkFlags = [
-    # requires wasm32-unknown-unknown target
+    # require wasm32-unknown-unknown target
     "--skip=codegen"
+    "--skip=publish"
   ];
 
   doInstallCheck = true;
 
-  env.RUSTY_V8_ARCHIVE = librusty_v8;
+  env = {
+    RUSTY_V8_ARCHIVE = librusty_v8;
+    # used by crates/cli/build.rs to set GIT_HASH at compile time
+    SPACETIMEDB_NIX_BUILD_GIT_COMMIT = finalAttrs.src.rev;
+    # required to make jemalloc_tikv_sys build
+    CFLAGS = "-O";
+  };
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgram = "${placeholder "out"}/bin/spacetime";
