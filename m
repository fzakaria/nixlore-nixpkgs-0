From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jwt-hack: add versionCheckHook
Date: Sun, 07 Jun 2026 22:57:00 +0000
Message-ID: <529303.patch.5c411d8a1c85@nixpkgs.nixlore.dev>
In-Reply-To: <529303@nixpkgs.nixlore.dev>
References: <529303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529303/commits/5c411d8a1c85ec54d393bf56c8dcf31c31eb557c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jw/jwt-hack/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/jw/jwt-hack/package.nix b/pkgs/by-name/jw/jwt-hack/package.nix
index 9ec417c6e438..2a090976f499 100644
--- a/pkgs/by-name/jw/jwt-hack/package.nix
+++ b/pkgs/by-name/jw/jwt-hack/package.nix
@@ -4,6 +4,7 @@
   openssl,
   pkg-config,
   rustPlatform,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -21,10 +22,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   buildInputs = [ openssl ];
 
   env.OPENSSL_NO_VENDOR = 1;
 
+  doInstallCheck = true;
+
   meta = {
     description = "JSON Web Token Hack Toolkit";
     homepage = "https://github.com/hahwul/jwt-hack";
