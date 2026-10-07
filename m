From: "Jose Garcia" <501jag3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steel-language-server: use openssl over vendored version
Date: Wed, 07 Oct 2026 02:11:03 +0000
Message-ID: <571148.patch.6e02008dd745@nixpkgs.nixlore.dev>
In-Reply-To: <571148@nixpkgs.nixlore.dev>
References: <571148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571148/commits/6e02008dd745af66cd526798a9edca6182cea70c
X-GitHub-Login: Joseg313
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steel-language-server/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/st/steel-language-server/package.nix b/pkgs/by-name/st/steel-language-server/package.nix
index bf38a130f847..ce1aad471525 100644
--- a/pkgs/by-name/st/steel-language-server/package.nix
+++ b/pkgs/by-name/st/steel-language-server/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   makeBinaryWrapper,
   steel,
+  openssl,
 }:
 rustPlatform.buildRustPackage {
   pname = "steel-language-server";
@@ -14,11 +15,15 @@ rustPlatform.buildRustPackage {
     postPatch
     ;
 
+  env.OPENSSL_NO_VENDOR = 1;
+
   nativeBuildInputs = [
     makeBinaryWrapper
     rustPlatform.bindgenHook
   ];
 
+  buildInputs = [ openssl ];
+
   cargoBuildFlags = [
     "--package"
     "steel-language-server"
