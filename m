From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-bundle: fix build with sys libs
Date: Sat, 07 Nov 2026 20:57:24 +0000
Message-ID: <584686.patch.735a55242fd5@nixpkgs.nixlore.dev>
In-Reply-To: <584686@nixpkgs.nixlore.dev>
References: <584686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584686/commits/735a55242fd55916b5011f14b5d6d551784acfa5
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ca/cargo-bundle/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-bundle/package.nix b/pkgs/by-name/ca/cargo-bundle/package.nix
index b911cf4ae6ff..2bcef304d9a5 100644
--- a/pkgs/by-name/ca/cargo-bundle/package.nix
+++ b/pkgs/by-name/ca/cargo-bundle/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchCrate,
+  aws-lc,
   pkg-config,
   stdenv,
   libxkbcommon,
@@ -30,11 +31,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # assuming a cargo debug-build layout (target/debug/cargo-bundle)
   patches = [ ./tests-env.patch ];
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    pkg-config
-  ];
+  nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  buildInputs = [
+    aws-lc
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     openssl
 
     # linked by the winit dev-dependency when tests build
