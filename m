From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkcs11-provider: 1.2.0 -> 1.3.0
Date: Fri, 09 Oct 2026 04:45:23 +0000
Message-ID: <571987.patch.8ba9cd960b58@nixpkgs.nixlore.dev>
In-Reply-To: <571987@nixpkgs.nixlore.dev>
References: <571987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571987/commits/8ba9cd960b58028f53df18e7953dcd922e9e2258
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkcs11-provider/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pk/pkcs11-provider/package.nix b/pkgs/by-name/pk/pkcs11-provider/package.nix
index c59149e3af43..aa2b0e4ed8ba 100644
--- a/pkgs/by-name/pk/pkcs11-provider/package.nix
+++ b/pkgs/by-name/pk/pkcs11-provider/package.nix
@@ -16,6 +16,7 @@
   pkg-config,
   valgrind,
   python3,
+  xxd,
   nix-update-script,
 }:
 
@@ -24,14 +25,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pkcs11-provider";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "openssl-projects";
     repo = "pkcs11-provider";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-rymH/0otZ553lKqfdTRR5ttNsom9A3ObNNxptqB/eno=";
+    hash = "sha256-//sVGWSXCRc7zimD78ykoyJ0gQk/LFrdf+A6yKJkxGs=";
   };
 
   buildInputs = [
@@ -54,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     gnutls
     openssl.bin
     expect
+    xxd
     pkcs11ProviderPython3
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
