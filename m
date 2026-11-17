From: "abc12345d" <44512722+abc12345d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keifu: use system oniguruma and use vendored libgit2
Date: Tue, 17 Nov 2026 23:59:23 +0000
Message-ID: <589694.patch.d7a6a2f56e81@nixpkgs.nixlore.dev>
In-Reply-To: <589694@nixpkgs.nixlore.dev>
References: <589694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589694/commits/d7a6a2f56e815eb9c2a6a7c50dd8baf61f8c13af
X-GitHub-Login: abc12345d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

assisted-by: Gemini 4 Argon
---
 pkgs/by-name/ke/keifu/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ke/keifu/package.nix b/pkgs/by-name/ke/keifu/package.nix
index 82613b741609..07eb847b53db 100644
--- a/pkgs/by-name/ke/keifu/package.nix
+++ b/pkgs/by-name/ke/keifu/package.nix
@@ -3,7 +3,6 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  libgit2,
   openssl,
   zlib,
   makeWrapper,
@@ -11,6 +10,7 @@
   stdenv,
   libiconv,
   nix-update-script,
+  oniguruma,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -33,15 +33,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    libgit2
     openssl
     zlib
+    oniguruma
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
-  env = {
-    OPENSSL_NO_VENDOR = true;
-  };
+  # libgit2-sys 0.17 needs libgit2 1.8, nixpkgs has 1.9: use the bundled copy
+  preBuild = ''
+    export LIBGIT2_NO_VENDOR=0
+  '';
 
   postInstall = ''
     wrapProgram $out/bin/keifu \
