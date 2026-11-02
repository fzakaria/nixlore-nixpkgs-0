From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgdog: 0.1.62 -> 0.1.64, use system aws-lc
Date: Mon, 02 Nov 2026 18:41:53 +0000
Message-ID: <582350.patch.f3218fb6444f@nixpkgs.nixlore.dev>
In-Reply-To: <582350@nixpkgs.nixlore.dev>
References: <582350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582350/commits/f3218fb6444f7b897af6c40a98ceb5450ee81cf0
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgdog/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pgdog/package.nix b/pkgs/by-name/pg/pgdog/package.nix
index 4c0b16df678c..0e783cdb80e2 100644
--- a/pkgs/by-name/pg/pgdog/package.nix
+++ b/pkgs/by-name/pg/pgdog/package.nix
@@ -1,29 +1,36 @@
 {
+  aws-lc,
+  bison,
   lib,
   clangStdenv,
   fetchFromGitHub,
+  flex,
+  icu,
   openssl,
+  perl,
   pkg-config,
+  readline,
   rustPlatform,
   useMoldLinker,
   versionCheckHook,
   withMold ? with clangStdenv.hostPlatform; isLinux,
+  zlib,
 }:
 let
   stdenv = if withMold then useMoldLinker clangStdenv else clangStdenv;
 in
 rustPlatform.buildRustPackage.override { inherit stdenv; } (finalAttrs: {
   pname = "pgdog";
-  version = "0.1.62";
+  version = "0.1.64";
 
   src = fetchFromGitHub {
     owner = "pgdogdev";
     repo = "pgdog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I8o1WuJzpojfCOPgwP7dHiRDvBJ7XNiGp0yk57po2Pc=";
+    hash = "sha256-8jk7kBGiYsqVeMXpnLjUX9NM0C940QeNL+ePZ3rR9pg=";
   };
 
-  cargoHash = "sha256-PM5E2Dp0N6NbtkQxtcrAR8xkjCcLhXKGrTEbcV2oOSs=";
+  cargoHash = "sha256-b/pIyN/Dp3xZQfO1GA31c6xmgxS/BopwHQcY3FxMaPo=";
 
   # Hardcoded paths for C compiler and linker
   postPatch = ''
@@ -37,12 +44,19 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    bison
+    flex
+    perl
     pkg-config
     rustPlatform.bindgenHook
   ];
 
   buildInputs = [
+    aws-lc
+    icu
     openssl
+    readline
+    zlib
   ];
 
   # Several tests rely on networking
