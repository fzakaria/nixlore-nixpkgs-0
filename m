From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sozu: fix build on x86_64-darwin
Date: Wed, 06 May 2026 02:24:13 +0000
Message-ID: <517110.patch.d90a02b5c3a4@nixpkgs.nixlore.dev>
In-Reply-To: <517110@nixpkgs.nixlore.dev>
References: <517110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517110/commits/d90a02b5c3a4b9445248a77229e3a5371174a193
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sozu/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sozu/package.nix b/pkgs/by-name/so/sozu/package.nix
index 9b88bdeb7d98..6e999b65c323 100644
--- a/pkgs/by-name/so/sozu/package.nix
+++ b/pkgs/by-name/so/sozu/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
+  fetchpatch2,
   protobuf,
   nix-update-script,
   testers,
@@ -16,12 +17,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "sozu-proxy";
     repo = "sozu";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-a/Pna2l1gRv4kxIyGUuUHlN+lIQemGjZXwM65Ccc24Y=";
   };
 
   cargoHash = "sha256-9ZmlUUdtVAvri9v+EJb6vRQ7Yc3FjRwU5I5Xe8je9/c=";
 
+  patches = [
+    # Fix build with Rust 1.82+ on Darwin: extern blocks must be unsafe.
+    (fetchpatch2 {
+      url = "https://github.com/sozu-proxy/sozu/commit/ec83fad967f2606d5d668679e138631a70ec7de5.patch?full_index=1";
+      hash = "sha256-chXehutcI4+gDwY1uUPgE4t0fgGOsEHPP8gMsnXNB10=";
+    })
+  ];
+
   nativeBuildInputs = [ protobuf ];
 
   doCheck = false;
@@ -38,7 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Open Source HTTP Reverse Proxy built in Rust for Immutable Infrastructures";
     homepage = "https://www.sozu.io";
-    changelog = "https://github.com/sozu-proxy/sozu/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/sozu-proxy/sozu/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Only;
     maintainers = [ ];
     mainProgram = "sozu";
