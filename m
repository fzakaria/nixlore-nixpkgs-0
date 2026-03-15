From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] pkcs11-provider: 1.1 -> 1.2.0
Date: Sun, 15 Mar 2026 17:04:55 +0000
Message-ID: <500139.patch.12888937972b@nixpkgs.nixlore.dev>
In-Reply-To: <500139@nixpkgs.nixlore.dev>
References: <500139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500139/commits/12888937972b006be6e7fa9d4631b0bb2f3884df
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ce4ff91c9119b1296461bf5a0076f42963029469)
---
 pkgs/by-name/pk/pkcs11-provider/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pk/pkcs11-provider/package.nix b/pkgs/by-name/pk/pkcs11-provider/package.nix
index b74d2043c42d..0b937ab4f6a0 100644
--- a/pkgs/by-name/pk/pkcs11-provider/package.nix
+++ b/pkgs/by-name/pk/pkcs11-provider/package.nix
@@ -24,14 +24,14 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "pkcs11-provider";
-  version = "1.1";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
-    owner = "latchset";
+    owner = "openssl-projects";
     repo = "pkcs11-provider";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-QXEwDl6pk8G5ba8lD4uYw2QuD3qS/sgd1od8crHct2s=";
+    hash = "sha256-rymH/0otZ553lKqfdTRR5ttNsom9A3ObNNxptqB/eno=";
   };
 
   buildInputs = [
@@ -54,9 +54,11 @@ stdenv.mkDerivation rec {
     gnutls
     openssl.bin
     expect
-    valgrind
     pkcs11ProviderPython3
   ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    valgrind
+  ]
   ++ lib.optionals stdenv.hostPlatform.isx86_64 [
     # softokn and kryoptic are OK; softhsm is pretty flaky.
     # This fails with a `pkcs11-provider:softhsm / tls - FAIL - exit status 1`.
@@ -69,12 +71,11 @@ stdenv.mkDerivation rec {
     KRYOPTIC = "${lib.getLib kryoptic}/lib";
   };
 
-  # Fix a typo in the Kryoptic test (remove this in v1.2).
+  # Need to search $KRYOPTIC for the path to the actual Kryoptic library.
   postPatch = ''
     patchShebangs --build .
     substituteInPlace tests/kryoptic-init.sh \
-      --replace-fail /usr/local/lib/kryoptic "\\''${KRYOPTIC}" \
-      --replace-fail "libkryoptic_pkcs11so" libkryoptic_pkcs11.so
+      --replace-fail /usr/local/lib/kryoptic "\\''${KRYOPTIC}"
   '';
 
   preInstall = ''
@@ -92,12 +93,15 @@ stdenv.mkDerivation rec {
   # Frequently fails due to a race condition.
   enableParallelInstalling = false;
 
+  # Tests bind to localhost.
+  __darwinAllowLocalNetworking = true;
+
   doCheck = true;
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
-      "v(\\d\\.\\d)"
+      "v(\\d+\\.\\d+\\.\\d+)"
     ];
   };
 
