From: "TudbuT" <forge-public@mail.tudbut.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edname: 1.0.1 -> 1.0.2
Date: Mon, 15 Dec 2025 08:19:05 +0000
Message-ID: <470954.patch.af7f1d5316dc@nixpkgs.nixlore.dev>
In-Reply-To: <470954@nixpkgs.nixlore.dev>
References: <470954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470954/commits/af7f1d5316dc57092dfda44479576a49b274e35a
X-GitHub-Login: TudbuT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edname/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ed/edname/package.nix b/pkgs/by-name/ed/edname/package.nix
index 92727ed16838..246b73e465b5 100644
--- a/pkgs/by-name/ed/edname/package.nix
+++ b/pkgs/by-name/ed/edname/package.nix
@@ -1,14 +1,16 @@
 {
   stdenv,
   coreutils,
+  findutils,
+  gnused,
   lib,
   fetchFromGitea,
   makeWrapper,
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
 
   pname = "edname";
-  version = "1.0.1";
+  version = "1.0.2";
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -16,8 +18,8 @@ stdenv.mkDerivation {
     domain = "git.tudbut.de";
     owner = "TudbuT";
     repo = "edname";
-    rev = "v1.0.1";
-    hash = "sha256-Bj7c18O+Z64KlpTNG3FvR17YM2GsTOUyFuapUyhgZ6M=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-8aT/xwdx/ORyCFfOu4LZuxUiErZ9ZiCdhJ/WKAiQwe0=";
   };
 
   installPhase = ''
@@ -27,6 +29,8 @@ stdenv.mkDerivation {
       --prefix PATH : "${
         lib.makeBinPath [
           coreutils
+          findutils
+          gnused
         ]
       }"
   '';
@@ -38,4 +42,4 @@ stdenv.mkDerivation {
     homepage = "https://git.tudbut.de/TudbuT/edname";
     mainProgram = "edname";
   };
-}
+})
