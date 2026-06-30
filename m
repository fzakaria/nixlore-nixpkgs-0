From: "Zain Kergaye" <zain@zkergaye.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vesktop: fix pnpm vunerable version
Date: Tue, 30 Jun 2026 23:38:40 +0000
Message-ID: <537227.patch.b3b1b533faf6@nixpkgs.nixlore.dev>
In-Reply-To: <537227@nixpkgs.nixlore.dev>
References: <537227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537227/commits/b3b1b533faf63bb3238abb5ca25f10ded658b531
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vesktop/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 5bde8c1f72f8..0fde0d7e5208 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -13,7 +13,7 @@
   pipewire,
   libpulseaudio,
   autoPatchelfHook,
-  pnpm_10_29_2,
+  pnpm_10,
   fetchPnpmDeps,
   pnpmConfigHook,
   nodejs,
@@ -27,6 +27,7 @@
 }:
 let
   electron = electron_40;
+  pnpm = pnpm_10;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vesktop";
@@ -46,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
       src
       patches
       ;
-    pnpm = pnpm_10_29_2;
+    inherit pnpm;
     fetcherVersion = 3;
     hash = "sha256-Ue1K1KmRi4gF7E519deVY7QH+22dqlECMjdA7Z7qDCA=";
   };
@@ -54,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
-    pnpm_10_29_2
+    pnpm
     jq
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
