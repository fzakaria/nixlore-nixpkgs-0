From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkcs11-provider: 1.2.0 -> 1.3.0-pre
Date: Mon, 15 Jun 2026 18:04:38 +0000
Message-ID: <532045.patch.ebb851f7f753@nixpkgs.nixlore.dev>
In-Reply-To: <532045@nixpkgs.nixlore.dev>
References: <532045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532045/commits/ebb851f7f753ccf5ea1cdc65efe0b8474c163389
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace with the final 1.3.0 release once it's out.
---
 pkgs/by-name/pk/pkcs11-provider/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pk/pkcs11-provider/package.nix b/pkgs/by-name/pk/pkcs11-provider/package.nix
index c59149e3af43..17ce372a225d 100644
--- a/pkgs/by-name/pk/pkcs11-provider/package.nix
+++ b/pkgs/by-name/pk/pkcs11-provider/package.nix
@@ -17,6 +17,7 @@
   valgrind,
   python3,
   nix-update-script,
+  xxd,
 }:
 
 let
@@ -24,14 +25,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pkcs11-provider";
-  version = "1.2.0";
+  version = "1.3.0-pre";
 
   src = fetchFromGitHub {
     owner = "openssl-projects";
     repo = "pkcs11-provider";
-    tag = "v${finalAttrs.version}";
+    rev = "371514650dbfae197f6e110716630f59c8cc352a";
     fetchSubmodules = true;
-    hash = "sha256-rymH/0otZ553lKqfdTRR5ttNsom9A3ObNNxptqB/eno=";
+    hash = "sha256-yGAgvzqQ46u2vdHVCV7la9FPy5zA/Zy+SLiQ8nnO5YM=";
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
