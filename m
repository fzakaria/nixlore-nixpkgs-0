From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sgx-sdk: unpin GCC
Date: Sun, 17 Aug 2025 20:40:07 +0000
Message-ID: <434553.patch.0ef1fe5c042f@nixpkgs.nixlore.dev>
In-Reply-To: <434553@nixpkgs.nixlore.dev>
References: <434553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434553/commits/0ef1fe5c042f608d26c5893736c79b69c6bf76d2
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix b/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix
index 78658736944b..49ae08fb0df2 100644
--- a/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix
+++ b/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix
@@ -1,5 +1,5 @@
 {
-  gcc11Stdenv,
+  stdenv,
   fetchFromGitHub,
   cmake,
   nasm,
@@ -7,7 +7,7 @@
   python3,
   extraCmakeFlags ? [ ],
 }:
-gcc11Stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "ipp-crypto";
   version = "2021.11.1";
 
@@ -25,6 +25,12 @@ gcc11Stdenv.mkDerivation rec {
   ]
   ++ extraCmakeFlags;
 
+  # Yes, it seems bad for a cryptography library to trigger this
+  # warning. We previously pinned an EOL GCC which avoided it, but this
+  # issue is present regardless of whether we use a compiler that flags
+  # it up or not; upstream just doesn’t test with modern compilers.
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=stringop-overflow";
+
   nativeBuildInputs = [
     cmake
     nasm
