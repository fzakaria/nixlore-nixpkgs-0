From: "Marco Desiderati" <desideratimarco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] snx-rs: 4.9.1 -> 5.0.2
Date: Fri, 30 Jan 2026 09:36:26 +0000
Message-ID: <485267.patch.91bc25b1da77@nixpkgs.nixlore.dev>
In-Reply-To: <485267@nixpkgs.nixlore.dev>
References: <485267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485267/commits/91bc25b1da773180e0b2cc517c1bc29ca90bc441
X-GitHub-Login: Shavyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snx-rs/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snx-rs/package.nix b/pkgs/by-name/sn/snx-rs/package.nix
index 4b9cb21ff217..34cd4eb02ce5 100644
--- a/pkgs/by-name/sn/snx-rs/package.nix
+++ b/pkgs/by-name/sn/snx-rs/package.nix
@@ -9,18 +9,19 @@
   rustPlatform,
   wrapGAppsHook4,
   graphene,
+  sqlite,
   nix-update-script,
   versionCheckHook,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "snx-rs";
-  version = "4.9.1";
+  version = "5.0.2";
 
   src = fetchFromGitHub {
     owner = "ancwrd1";
     repo = "snx-rs";
     tag = "v${version}";
-    hash = "sha256-7qmwi/hV8Ev+rdG00hIrQ8yMkb/yxAvG49SAvjsO4GQ=";
+    hash = "sha256-TtYTxiAPRkWtonkznGDPPlznEqF2sYKoyvMGUoo39H8=";
   };
 
   passthru.updateScript = nix-update-script { };
@@ -36,6 +37,7 @@ rustPlatform.buildRustPackage rec {
     kdePackages.kstatusnotifieritem
     openssl
     graphene
+    sqlite
   ];
 
   checkFlags = [
@@ -47,7 +49,7 @@ rustPlatform.buildRustPackage rec {
     versionCheckHook
   ];
 
-  cargoHash = "sha256-RRmssKIzxhcmZjTqF0fRmw8XyyHFRwLJtGOF/xeD78w=";
+  cargoHash = "sha256-boXI4eV5HdhVIf5wFWl3ULyR2edokTpuLVTjxfqNTaE=";
 
   doInstallCheck = true;
   versionCheckProgram = "${placeholder "out"}/bin/snx-rs";
