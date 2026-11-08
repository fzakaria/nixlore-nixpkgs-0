From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] chhoto-url: fix build
Date: Sun, 08 Nov 2026 17:02:26 +0000
Message-ID: <585005.patch.d9faaa018a26@nixpkgs.nixlore.dev>
In-Reply-To: <585005@nixpkgs.nixlore.dev>
References: <585005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585005/commits/d9faaa018a26a635cf8b26cd1cd42e17b1d8b423
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chhoto-url/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ch/chhoto-url/package.nix b/pkgs/by-name/ch/chhoto-url/package.nix
index 7ba98451b456..19c410a95b97 100644
--- a/pkgs/by-name/ch/chhoto-url/package.nix
+++ b/pkgs/by-name/ch/chhoto-url/package.nix
@@ -2,6 +2,9 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  sqlite,
+  zstd,
   nixosTests,
   nix-update-script,
 }:
@@ -29,6 +32,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-23nDGYjGW4gL7sKh2YPPxkTUaxIQFRbPtVUVFDUlbHo=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    sqlite
+    zstd
+  ];
+
   postInstall = ''
     mkdir -p $out/share/chhoto-url
     cp -r ${finalAttrs.src}/frontend $out/share/chhoto-url/frontend
