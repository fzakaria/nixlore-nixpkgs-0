From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matrix-hookshot: 7.3.3 -> 7.4.0
Date: Mon, 17 Aug 2026 21:44:27 +0000
Message-ID: <553726.patch.721ec08866b4@nixpkgs.nixlore.dev>
In-Reply-To: <553726@nixpkgs.nixlore.dev>
References: <553726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553726/commits/721ec08866b4c1d77583e353aeac1988f260ee1f
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/matrix-org/matrix-hookshot/compare/7.3.3...7.4.0

Changelog: https://github.com/matrix-org/matrix-hookshot/blob/7.4.0/CHANGELOG.md

Also includes a platforms tweak to permit building on darwin

(cherry picked from commit 44f82dd660da3452ffa210cf4f1e3f3216216080)
---
 pkgs/by-name/ma/matrix-hookshot/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-hookshot/package.nix b/pkgs/by-name/ma/matrix-hookshot/package.nix
index 85c9fd4dac82..537711e88b3b 100644
--- a/pkgs/by-name/ma/matrix-hookshot/package.nix
+++ b/pkgs/by-name/ma/matrix-hookshot/package.nix
@@ -18,23 +18,23 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "matrix-hookshot";
-  version = "7.3.3";
+  version = "7.4.0";
 
   src = fetchFromGitHub {
     owner = "matrix-org";
     repo = "matrix-hookshot";
     tag = finalAttrs.version;
-    hash = "sha256-SVQsXzQU3TTiKjd1manEsqL/Ui6s/sFoZPBf9mWp31k=";
+    hash = "sha256-Nsbs3m1sFQaJGqVW8Jk8kSMYXrRnqLBVs6glpuP76ps=";
   };
 
   offlineCache = fetchYarnDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-1J2a0ZRARYOEQE70WnKZlgwjIwafPfmgBtUVXX106lg=";
+    hash = "sha256-93g8DvTZACDhURoMCaeg5Zqpk1dnbOqscRkSV9lnYCI=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-EMwrIo17d5+LTczv4/+4m6XALfH0dCHnWtBU17h+mxI=";
+    hash = "sha256-FKCzafDeqJs1o24H+Qy/9vRJeG5bEa+/y+yp4T2ADVg=";
   };
 
   buildInputs = [ openssl ];
@@ -62,7 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preBuild
 
     yarn run build:app:rs --target ${stdenv.hostPlatform.rust.rustcTargetSpec}
-    yarn run build:app:fix-defs
     yarn run build:app
     yarn run build:web
 
@@ -105,6 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "matrix-hookshot";
     maintainers = with lib.maintainers; [ chvp ];
     license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 })
