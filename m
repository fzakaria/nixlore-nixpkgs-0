From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nss: enable strictDeps and structuredAttrs
Date: Fri, 04 Dec 2026 07:54:02 +0000
Message-ID: <597390.patch.968f223642d9@nixpkgs.nixlore.dev>
In-Reply-To: <597390@nixpkgs.nixlore.dev>
References: <597390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597390/commits/968f223642d958b2436cfca8f9b667a75a48785c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nss/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
index ac0f11d02d85..357be4ff7f88 100644
--- a/pkgs/development/libraries/nss/generic.nix
+++ b/pkgs/development/libraries/nss/generic.nix
@@ -8,6 +8,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   nspr,
   perl,
   installShellFiles,
@@ -43,6 +44,9 @@ stdenv.mkDerivation rec {
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     perl
     ninja
@@ -55,6 +59,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of nss-config
     zlib
     sqlite
   ];
