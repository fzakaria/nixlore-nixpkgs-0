From: "Xyven" <git@xyven.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: use upstream configure targets for cross compilation
Date: Thu, 15 Oct 2026 21:27:33 +0000
Message-ID: <574615.patch.3525e1498388@nixpkgs.nixlore.dev>
In-Reply-To: <574615@nixpkgs.nixlore.dev>
References: <574615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574615/commits/3525e14983887849781f66bc00d54f933bec3c63
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ensures that cross-compilation builds actually use the target specific
configuration argument for that architecture, instead of the generic C
target. This ensures all platform specific optimizations are correctly
available in the compiled artifacts.
---
 pkgs/development/libraries/openssl/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index c0d299f6b7e2..7fb8ce9caf49 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -160,6 +160,20 @@ let
           else if stdenv.hostPlatform.isLinux then
             if stdenv.hostPlatform.isx86_64 then
               "./Configure linux-x86_64"
+            else if stdenv.hostPlatform.isx86_32 then
+              "./Configure linux-x86"
+            else if stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLittleEndian then
+              "./Configure linux-aarch64"
+            else if stdenv.hostPlatform.isAarch32 then
+              "./Configure linux-armv4"
+            else if stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isLittleEndian then
+              "./Configure linux-ppc64le"
+            else if stdenv.hostPlatform.isS390x then
+              "./Configure linux64-s390x"
+            else if stdenv.hostPlatform.isLoongArch64 then
+              "./Configure linux64-loongarch64"
+            else if stdenv.hostPlatform.isAlpha then
+              "./Configure linux-alpha-gcc"
             else if stdenv.hostPlatform.isMicroBlaze then
               "./Configure linux-latomic"
             else if stdenv.hostPlatform.isMips32 then
