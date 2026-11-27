From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sozu: 1.1.1 -> 2.3.6
Date: Fri, 27 Nov 2026 23:32:30 +0000
Message-ID: <594388.patch.48843e3b2f95@nixpkgs.nixlore.dev>
In-Reply-To: <594388@nixpkgs.nixlore.dev>
References: <594388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594388/commits/48843e3b2f95809509f2c530cf41ae822d56f14a
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/so/sozu/package.nix | 30 ++++++++----------------------
 1 file changed, 8 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/so/sozu/package.nix b/pkgs/by-name/so/sozu/package.nix
index a5af24d80601..1b0787ea247f 100644
--- a/pkgs/by-name/so/sozu/package.nix
+++ b/pkgs/by-name/so/sozu/package.nix
@@ -3,34 +3,24 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
-  fetchpatch2,
   protobuf,
   rust-jemalloc-sys,
   nix-update-script,
-  testers,
-  sozu,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sozu";
-  version = "1.1.1";
+  version = "2.3.6";
 
   src = fetchFromGitHub {
     owner = "sozu-proxy";
     repo = "sozu";
     tag = finalAttrs.version;
-    hash = "sha256-a/Pna2l1gRv4kxIyGUuUHlN+lIQemGjZXwM65Ccc24Y=";
+    hash = "sha256-1fUO5II+tg4cmZ0gj6rRNOvkOq/hobav3FlZm3OuIiE=";
   };
 
-  cargoHash = "sha256-9ZmlUUdtVAvri9v+EJb6vRQ7Yc3FjRwU5I5Xe8je9/c=";
-
-  patches = [
-    # Fix build with Rust 1.82+ on Darwin: extern blocks must be unsafe.
-    (fetchpatch2 {
-      url = "https://github.com/sozu-proxy/sozu/commit/ec83fad967f2606d5d668679e138631a70ec7de5.patch?full_index=1";
-      hash = "sha256-chXehutcI4+gDwY1uUPgE4t0fgGOsEHPP8gMsnXNB10=";
-    })
-  ];
+  cargoHash = "sha256-XHL1T/+WQJKIbkYckV6qLPDq/RwP7ffXhFeO5M6WiPo=";
 
   nativeBuildInputs = [ protobuf ];
 
@@ -38,14 +28,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doCheck = false;
 
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = sozu;
-      command = "sozu --version";
-      version = "${finalAttrs.version}";
-    };
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Open Source HTTP Reverse Proxy built in Rust for Immutable Infrastructures";
