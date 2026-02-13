From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtags: 2.41-unstable-2025-12-29 -> 2.46
Date: Fri, 13 Feb 2026 22:01:35 +0000
Message-ID: <490235.patch.84acd3831c09@nixpkgs.nixlore.dev>
In-Reply-To: <490235@nixpkgs.nixlore.dev>
References: <490235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490235/commits/84acd3831c099086d8df96ee8556720f797be696
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtags/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/rt/rtags/package.nix b/pkgs/by-name/rt/rtags/package.nix
index 8b171e59b026..aa37a4b8b709 100644
--- a/pkgs/by-name/rt/rtags/package.nix
+++ b/pkgs/by-name/rt/rtags/package.nix
@@ -7,17 +7,22 @@
   openssl,
   emacs,
   pkg-config,
+  darwin,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rtags";
-  version = "2.41-unstable-2025-12-29";
+  version = "2.46";
   nativeBuildInputs = [
     cmake
     pkg-config
     llvmPackages.llvm.dev
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.DarwinTools
   ];
+
   buildInputs = [
     llvmPackages.llvm
     llvmPackages.libclang
@@ -29,8 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "andersbakken";
     repo = "rtags";
-    rev = "b518bf30878d0804e95f60eb509c0bab9678eb68";
-    hash = "sha256-Y5oZwVyZcIBZKv4Fwpr8jIpzVZ1Wc2SEbZoe1xw6xe8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uibS9Jg9jtniiZMtc5pCauT3kbBCL2uuYjXso5wBn1w=";
     fetchSubmodules = true;
     # unicode file names lead to different checksums on HFS+ vs. other
     # filesystems because of unicode normalisation
@@ -44,9 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
            LIBCLANG_LIBDIR="${llvmPackages.clang.cc}/lib"
   '';
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "C/C++ client-server indexer based on clang";
