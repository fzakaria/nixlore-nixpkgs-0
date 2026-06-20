From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] openssl: HACK: Handle x32 in configureScript
Date: Sat, 20 Jun 2026 14:27:18 +0000
Message-ID: <533626.patch.664b41543997@nixpkgs.nixlore.dev>
In-Reply-To: <533626@nixpkgs.nixlore.dev>
References: <533626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533626/commits/664b4154399744d06b6807493dc458e3ec400c12
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openssl/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 89b6496971c1..090d1f6bd159 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -147,7 +147,7 @@ let
           armv7l-linux = "./Configure linux-armv4 -march=armv7-a";
           x86_64-darwin = "./Configure darwin64-x86_64-cc";
           aarch64-darwin = "./Configure darwin64-arm64-cc";
-          x86_64-linux = "./Configure linux-x86_64";
+          # x86_64-linux = "./Configure linux-x86_64";
           x86_64-solaris = "./Configure solaris64-x86_64-gcc";
           powerpc-linux = "./Configure linux-ppc";
           powerpc64-linux = "./Configure linux-ppc64";
@@ -157,7 +157,11 @@ let
           riscv64-linux = "./Configure linux64-riscv64";
         }
         .${stdenv.hostPlatform.system} or (
-          if stdenv.hostPlatform == stdenv.buildPlatform then
+          if stdenv.hostPlatform.isX32 then
+            "./Configure linux-x32"
+          else if stdenv.hostPlatform.system == "x86_64-linux" then
+            "./Configure linux-x86_64"
+          else if stdenv.hostPlatform == stdenv.buildPlatform then
             "./config"
           else if stdenv.hostPlatform.isBSD then
             if stdenv.hostPlatform.isx86_64 then
@@ -173,7 +177,9 @@ let
               )
             }"
           else if stdenv.hostPlatform.isLinux then
-            if stdenv.hostPlatform.isx86_64 then
+            if stdenv.hostPlatform.isX32 then
+              "./Configure linux-x32"
+            else if stdenv.hostPlatform.isx86_64 then
               "./Configure linux-x86_64"
             else if stdenv.hostPlatform.isMicroBlaze then
               "./Configure linux-latomic"
