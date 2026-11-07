From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] radicle-node: fix build
Date: Sat, 07 Nov 2026 15:32:33 +0000
Message-ID: <584537.patch.0c6e0bf559a9@nixpkgs.nixlore.dev>
In-Reply-To: <584537@nixpkgs.nixlore.dev>
References: <584537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584537/commits/0c6e0bf559a9df6675c14ce8c8d79e0ce31c3fc6
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-node/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/radicle-node/package.nix b/pkgs/by-name/ra/radicle-node/package.nix
index c1cdf8c32143..c864a51ea027 100644
--- a/pkgs/by-name/ra/radicle-node/package.nix
+++ b/pkgs/by-name/ra/radicle-node/package.nix
@@ -6,6 +6,8 @@
   jq,
   lib,
   makeBinaryWrapper,
+  pkg-config,
+  libgit2,
   man-db,
   nixosTests,
   openssh,
@@ -47,8 +49,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     asciidoctor
     installShellFiles
     makeBinaryWrapper
+    pkg-config
   ];
-  nativeCheckInputs = [ gitMinimal ];
+
+  buildInputs = [ libgit2 ];
 
   preBuild = ''
     export GIT_HEAD=$(<$src/.git_head)
@@ -61,6 +65,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--package=radicle-remote-helper"
   ];
 
+  nativeCheckInputs = [ gitMinimal ];
+
   cargoTestFlags = finalAttrs.cargoBuildFlags;
 
   # tests regularly time out on aarch64
