From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openonload: 9.0.2 -> 9.2.2
Date: Thu, 03 Dec 2026 10:09:29 +0000
Message-ID: <597010.patch.2d66a581573d@nixpkgs.nixlore.dev>
In-Reply-To: <597010@nixpkgs.nixlore.dev>
References: <597010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597010/commits/2d66a581573d6995446d9db85decfc28bcfd4156
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openonload/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/openonload/package.nix b/pkgs/by-name/op/openonload/package.nix
index 3808956a737c..e7c39eed15ab 100644
--- a/pkgs/by-name/op/openonload/package.nix
+++ b/pkgs/by-name/op/openonload/package.nix
@@ -7,20 +7,19 @@
   which,
   libcap,
   makeWrapper,
-  nix-update-script,
   perl,
   libmnl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openonload";
-  version = "9.0.2";
+  version = "9.2.2";
 
   src = fetchFromGitHub {
     owner = "Xilinx-CNS";
     repo = "onload";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-wyvTtOjD6fwuT2OGGhr10F0Q7hXE97mGREhq7Ns14hw=";
+    rev = "f4283aa7258cbaaf1f0c9946a67176b1b4997003";
+    hash = "sha256-kutAuqvgJ7s3bW7oHGozT9aE4jx2E7yyi6593+FMoeU=";
   };
 
   nativeBuildInputs = [
@@ -33,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
     libpcap
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-variable";
+
   configurePhase = ''
     runHook preConfigure
     export PATH="$PWD/scripts:$PATH"
@@ -145,8 +146,6 @@ stdenv.mkDerivation (finalAttrs: {
     rm -v build/gnu_x86_64/lib/cplane/*.so*
   '';
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "OpenOnLoad high performance network stack from Solarflare";
     homepage = "https://github.com/Xilinx-CNS/onload";
