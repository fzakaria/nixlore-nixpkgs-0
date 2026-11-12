From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonic-server: fix build with system zstd and jemalloc
Date: Thu, 12 Nov 2026 07:28:36 +0000
Message-ID: <587056.patch.ba4d8df74b69@nixpkgs.nixlore.dev>
In-Reply-To: <587056@nixpkgs.nixlore.dev>
References: <587056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587056/commits/ba4d8df74b698ff12ccf0482921f3271e311830d
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra: https://hydra.nixos.org/build/352701274
ZHF: #584347
Related: #537108
---
 pkgs/by-name/so/sonic-server/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/so/sonic-server/package.nix b/pkgs/by-name/so/sonic-server/package.nix
index 28cda97d8aca..d92a7c23abee 100644
--- a/pkgs/by-name/so/sonic-server/package.nix
+++ b/pkgs/by-name/so/sonic-server/package.nix
@@ -4,8 +4,11 @@
   fetchFromGitHub,
   nix-update-script,
   nixosTests,
+  pkg-config,
+  rust-jemalloc-sys-unprefixed,
   rustPlatform,
   versionCheckHook,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -22,9 +25,15 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-HahfO0WcaCjGrTkfVTge/LP/H/rQN0PqrusGYp80RBY=";
 
   nativeBuildInputs = [
+    pkg-config
     rustPlatform.bindgenHook
   ];
 
+  buildInputs = [
+    rust-jemalloc-sys-unprefixed
+    zstd
+  ];
+
   postPatch = ''
     substituteInPlace server/src/main.rs \
       --replace-fail "./config.cfg" "$out/etc/sonic/config.cfg"
