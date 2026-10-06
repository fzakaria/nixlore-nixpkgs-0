From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bat: use libgit2 over vendored version
Date: Tue, 06 Oct 2026 17:30:58 +0000
Message-ID: <570952.patch.d1d7f64e2ebd@nixpkgs.nixlore.dev>
In-Reply-To: <570952@nixpkgs.nixlore.dev>
References: <570952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570952/commits/d1d7f64e2ebd93764b795c038c63379debf4d809
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ba/bat/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ba/bat/package.nix b/pkgs/by-name/ba/bat/package.nix
index 88dd238bfc8e..ef0055f68835 100644
--- a/pkgs/by-name/ba/bat/package.nix
+++ b/pkgs/by-name/ba/bat/package.nix
@@ -6,6 +6,7 @@
   less,
   installShellFiles,
   makeWrapper,
+  libgit2,
   zlib,
   versionCheckHook,
 }:
@@ -25,6 +26,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-WRLCs1hrwFT3tya9CzKUuh5g+6fYqKDtv3yvDx8Wws8=";
 
+  env.LIBGIT2_NO_VENDOR = 1;
+
   nativeBuildInputs = [
     pkg-config
     installShellFiles
@@ -32,6 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    libgit2
     zlib
   ];
 
