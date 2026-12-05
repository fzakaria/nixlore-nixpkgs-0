From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] softhsm: enable structuredAttrs
Date: Sat, 05 Dec 2026 19:50:58 +0000
Message-ID: <598077.patch.0a244ce36fa5@nixpkgs.nixlore.dev>
In-Reply-To: <598077@nixpkgs.nixlore.dev>
References: <598077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598077/commits/0a244ce36fa5fa8f80b80dfdf7a2966055ae5376
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/softhsm/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/softhsm/package.nix b/pkgs/by-name/so/softhsm/package.nix
index ce734c965c2b..0a8a56c7dc3b 100644
--- a/pkgs/by-name/so/softhsm/package.nix
+++ b/pkgs/by-name/so/softhsm/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "softhsm";
     repo = "SoftHSMv2";
-    rev = "${finalAttrs.version}";
+    tag = finalAttrs.version;
     hash = "sha256-gwqdgGCVPQwPkE6gFlZxZdk6Ln/qZn3CmMfbcLm9p04=";
   };
 
@@ -43,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = "rm -rf $out/var";
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.softhsm.org/";
     description = "Cryptographic store accessible through a PKCS #11 interface";
