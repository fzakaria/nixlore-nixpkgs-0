From: "GnomedDev" <daisy2005thomas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-bundle: add missing system dependencies
Date: Sat, 07 Nov 2026 17:14:22 +0000
Message-ID: <584581.patch.ff38fcd60975@nixpkgs.nixlore.dev>
In-Reply-To: <584581@nixpkgs.nixlore.dev>
References: <584581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584581/commits/ff38fcd6097564e8584aa095b1ad3aa62b7ebcac
X-GitHub-Login: GnomedDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-bundle/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-bundle/package.nix b/pkgs/by-name/ca/cargo-bundle/package.nix
index b911cf4ae6ff..b31cfbc23ebe 100644
--- a/pkgs/by-name/ca/cargo-bundle/package.nix
+++ b/pkgs/by-name/ca/cargo-bundle/package.nix
@@ -4,6 +4,7 @@
   fetchCrate,
   pkg-config,
   stdenv,
+  aws-lc,
   libxkbcommon,
   wayland,
   openssl,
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
