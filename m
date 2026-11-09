From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iamb: use system aws-lc, sqlite
Date: Mon, 09 Nov 2026 09:56:26 +0000
Message-ID: <585356.patch.f7429fcb9442@nixpkgs.nixlore.dev>
In-Reply-To: <585356@nixpkgs.nixlore.dev>
References: <585356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585356/commits/f7429fcb94421951444c8ac325e1f82bd64d156c
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ia/iamb/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ia/iamb/package.nix b/pkgs/by-name/ia/iamb/package.nix
index ff3697e1f7c1..86e20221c695 100644
--- a/pkgs/by-name/ia/iamb/package.nix
+++ b/pkgs/by-name/ia/iamb/package.nix
@@ -5,6 +5,9 @@
   installShellFiles,
   versionCheckHook,
   nix-update-script,
+  aws-lc,
+  pkg-config,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -23,9 +26,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-GZQk7bw8VFq6gEiJ2sLgbkvTACKxZlNbkI54cHt5dVc=";
 
   nativeBuildInputs = [
+    pkg-config
     installShellFiles
   ];
 
+  buildInputs = [
+    aws-lc
+    sqlite
+  ];
+
   postInstall = ''
     installManPage $src/docs/iamb.{1,5}
     install -D $src/docs/iamb.svg -t $out/share/icons/hicolor/scalable/apps
