From: "Woeter" <skippedlead@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinycc: fix libtcc pkg-config output paths
Date: Fri, 04 Dec 2026 14:35:06 +0000
Message-ID: <597521.patch.6bfecff625a0@nixpkgs.nixlore.dev>
In-Reply-To: <597521@nixpkgs.nixlore.dev>
References: <597521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597521/commits/6bfecff625a088a212048ae08e27edea0c7a549b
X-GitHub-Login: woeter69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (OpenAI GPT-6.2)
---
 pkgs/by-name/ti/tinycc/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tinycc/package.nix b/pkgs/by-name/ti/tinycc/package.nix
index 6bdc2846971e..f38548005acd 100644
--- a/pkgs/by-name/ti/tinycc/package.nix
+++ b/pkgs/by-name/ti/tinycc/package.nix
@@ -50,8 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
         ];
         variables = {
           prefix = "${placeholder "out"}";
-          includedir = "${placeholder "dev"}/include";
-          libdir = "${placeholder "lib"}/lib";
+          includedir = "@includedir@";
+          libdir = "@libdir@";
         };
         description = "Tiny C compiler backend";
       };
@@ -98,6 +98,10 @@ stdenv.mkDerivation (finalAttrs: {
     makeFlagsArray+=("TCC_X=i386-win32 x86_64-win32 arm arm64 arm-wince c67 riscv64 arm64-osx")
   '';
 
+  # copyPkgconfigItems will substitute these in the pkg-config file
+  env.includedir = "${placeholder "dev"}/include";
+  env.libdir = "${placeholder "lib"}/lib";
+
   env.NIX_CFLAGS_COMPILE = toString [
     "-Wno-error=implicit-int"
     "-Wno-error=int-conversion"
