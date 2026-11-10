From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-geiger: 0.13.0 -> 0.14.0
Date: Tue, 10 Nov 2026 01:12:56 +0000
Message-ID: <585825.patch.96a46145f77e@nixpkgs.nixlore.dev>
In-Reply-To: <585825@nixpkgs.nixlore.dev>
References: <585825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585825/commits/96a46145f77eaafac9872a00769cfe216dbb6993
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-geiger/package.nix | 28 +++++++++++-------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-geiger/package.nix b/pkgs/by-name/ca/cargo-geiger/package.nix
index 5fe6aee41ea7..c4d1625287fd 100644
--- a/pkgs/by-name/ca/cargo-geiger/package.nix
+++ b/pkgs/by-name/ca/cargo-geiger/package.nix
@@ -12,40 +12,38 @@
   testers,
   cargo-geiger,
   writableTmpDirAsHomeHook,
+  libgit2,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-geiger";
-  version = "0.13.0";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "geiger-rs";
     repo = "cargo-geiger";
-    tag = "cargo-geiger-${finalAttrs.version}";
-    hash = "sha256-dZ71WbTKsR6g5UhWuJNfNAAqNNxbTgwL5fsgkm50BaM=";
+    tag = "geiger-${finalAttrs.version}";
+    hash = "sha256-u2WAwGiiZF0qu97QIlsbUO+zFGAjrSQOtMvPsItEpRk=";
   };
 
-  cargoHash = "sha256-GgCmUNOwvyTB82Y/ddgJIAb1SpO4mRPjECqCagJ8GmE=";
+  cargoHash = "sha256-MAa268ey/fufKLzrjW8rJmS6GF4hy5NJVsu3pRAKcac=";
 
-  postPatch = ''
-    # https://github.com/geiger-rs/cargo-geiger/pull/562
-    # Fix unused import warning which is treated as an error
-    substituteInPlace cargo-geiger/tests/integration_tests.rs \
-      --replace-fail "use std::env;" ""
-  '';
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  # curl-sys wants to run curl-config on darwin
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ curl.dev ];
 
   buildInputs = [
     openssl
+    libgit2
+    sqlite
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
     curl
   ];
-  nativeBuildInputs = [
-    pkg-config
-  ]
-  # curl-sys wants to run curl-config on darwin
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ curl.dev ];
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
