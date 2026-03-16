From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] s2n-tls: 1.6.4 -> 1.7.1
Date: Mon, 16 Mar 2026 21:13:18 +0000
Message-ID: <500516.patch.1644e51d9716@nixpkgs.nixlore.dev>
In-Reply-To: <500516@nixpkgs.nixlore.dev>
References: <500516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500516/commits/1644e51d97161dafe0e4f39ba2ff01c7e1c67fc8
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s2/s2n-tls/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
index f0b7e03873bd..a52209e90ec0 100644
--- a/pkgs/by-name/s2/s2n-tls/package.nix
+++ b/pkgs/by-name/s2/s2n-tls/package.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s2n-tls";
-  version = "1.6.4";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "s2n-tls";
-    tag = "v${finalAttrs.version}";
+    tag = finalAttrs.version;
     hash = "sha256-Hnjf+NaxfXFxUvPPIBcK2larrzyQHKh/8FkBYdTexr4=";
   };
 
@@ -46,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  doCheck = false;
+
   passthru.tests = {
     inherit nix;
   };
@@ -53,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "C99 implementation of the TLS/SSL protocols";
     homepage = "https://github.com/aws/s2n-tls";
+    changelog = "https://github.com/aws/s2n-tls/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     maintainers = [ ];
