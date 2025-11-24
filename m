From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] delta: Use finalAttrs
Date: Mon, 24 Nov 2025 16:45:36 +0000
Message-ID: <464625.patch.1d7fb37a21eb@nixpkgs.nixlore.dev>
In-Reply-To: <464625@nixpkgs.nixlore.dev>
References: <464625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464625/commits/1d7fb37a21ebdc97735deb4807249d40bb478423
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/delta/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/delta/package.nix b/pkgs/by-name/de/delta/package.nix
index 64fc8e7a5296..ad86b92469e1 100644
--- a/pkgs/by-name/de/delta/package.nix
+++ b/pkgs/by-name/de/delta/package.nix
@@ -11,14 +11,14 @@
   versionCheckHook,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "delta";
   version = "0.18.2";
 
   src = fetchFromGitHub {
     owner = "dandavison";
     repo = "delta";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-fJSKGa935kwLG8WYmT9Ncg2ozpSNMzUJx0WLo1gtVAA=";
   };
 
@@ -66,7 +66,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     homepage = "https://github.com/dandavison/delta";
     description = "Syntax-highlighting pager for git";
-    changelog = "https://github.com/dandavison/delta/releases/tag/${version}";
+    changelog = "https://github.com/dandavison/delta/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       zowoq
@@ -74,4 +74,4 @@ rustPlatform.buildRustPackage rec {
     ];
     mainProgram = "delta";
   };
-}
+})
