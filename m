From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/55] rufin: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:00 +0000
Message-ID: <582104.patch.2085e7fa1696@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/2085e7fa169643e4f1f9312b099f237a10928de1
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rufin/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rufin/package.nix b/pkgs/by-name/ru/rufin/package.nix
index 10ef52db55d3..58b7adfe3495 100644
--- a/pkgs/by-name/ru/rufin/package.nix
+++ b/pkgs/by-name/ru/rufin/package.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     rustPlatform.cargoSetupHook
     rustc
     wrapGAppsHook4
+    cacert
   ];
 
   buildInputs = [
@@ -66,8 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = false;
 
-  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-
   cmakeFlags = [
     (lib.cmakeFeature "RUFIN_BUILD_IDENTITY" "stable")
     (lib.cmakeBool "RUFIN_CARGO_FROZEN" true)
