From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-rpxy: fix build with system aws-lc
Date: Mon, 09 Nov 2026 18:44:26 +0000
Message-ID: <585631.patch.189ef48bcafd@nixpkgs.nixlore.dev>
In-Reply-To: <585631@nixpkgs.nixlore.dev>
References: <585631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585631/commits/189ef48bcafdebafb8133a1d0fa1f0557a7dcb10
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-rpxy/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ru/rust-rpxy/package.nix b/pkgs/by-name/ru/rust-rpxy/package.nix
index a268c146cff9..a097eb0ebc88 100644
--- a/pkgs/by-name/ru/rust-rpxy/package.nix
+++ b/pkgs/by-name/ru/rust-rpxy/package.nix
@@ -3,6 +3,8 @@
   fetchFromGitHub,
   rustPlatform,
   cacert,
+  pkg-config,
+  aws-lc,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rust-rpxy";
@@ -20,6 +22,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     cacert
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
   ];
 
   cargoHash = "sha256-sehnZSQnlb1yd8A7iE/D5kuGX45QeIB2jcndpIt2Nzg=";
