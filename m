From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-edit: add updateScript and mainProgram
Date: Wed, 21 Jan 2026 07:14:11 +0000
Message-ID: <482198.patch.3a1e393bb574@nixpkgs.nixlore.dev>
In-Reply-To: <482198@nixpkgs.nixlore.dev>
References: <482198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482198/commits/3a1e393bb5748abaa16f25364b84542348376a33
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-edit/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-edit/package.nix b/pkgs/by-name/ca/cargo-edit/package.nix
index facc5772dae0..74a94174d12b 100644
--- a/pkgs/by-name/ca/cargo-edit/package.nix
+++ b/pkgs/by-name/ca/cargo-edit/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   openssl,
   zlib,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -27,6 +28,8 @@ rustPlatform.buildRustPackage rec {
     zlib
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   doCheck = false; # integration tests depend on changing cargo config
 
   meta = {
@@ -37,6 +40,7 @@ rustPlatform.buildRustPackage rec {
       asl20 # or
       mit
     ];
+    mainProgram = "cargo-edit";
     maintainers = with lib.maintainers; [
       gerschtli
       jb55
