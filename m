From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] made fvp version and hash custom
Date: Tue, 25 Nov 2025 18:49:04 +0000
Message-ID: <465019.patch.e99f47cc97b8@nixpkgs.nixlore.dev>
In-Reply-To: <465019@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019/commits/e99f47cc97b8d7306a3d051672264ed3b05b6ff6
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/dart/package-source-builders/fvp/default.nix  | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix b/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix
index d9eafdac479a..42cbfef1ee85 100644
--- a/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix
@@ -1,6 +1,8 @@
 {
   stdenv,
   fetchurl,
+  fvpVersion,
+  fvpHash,
 }:
 
 { version, src, ... }:
@@ -8,8 +10,8 @@
 let
   # MDK SDK required by fvp plugin
   mdk-sdk = fetchurl {
-    url = "https://sourceforge.net/projects/mdk-sdk/files/nightly/mdk-sdk-linux-x64.tar.xz";
-    hash = "sha256-eFfcMNgjns89BS3LxJ0Ts1qnaQLn92hrKxkXeAsJ1Z4=";
+    url = "https://github.com/wang-bin/mdk-sdk/releases/download/v${fvpVersion}/mdk-sdk-linux-x64.tar.xz";
+    hash = fvpHash;
   };
 in
 stdenv.mkDerivation {
