From: "Kermina Awad" <kerminaawad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ente-web: 1.2.22 -> 1.3.10
Date: Mon, 16 Feb 2026 15:36:25 +0000
Message-ID: <491080.patch.d528c112e0dc@nixpkgs.nixlore.dev>
In-Reply-To: <491080@nixpkgs.nixlore.dev>
References: <491080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491080/commits/d528c112e0dcc4efc8a36c090118d84a4a2db1e8
X-GitHub-Login: nicegamer7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5e1b888ad5299001bace6c42edbcf57391f7c856)
---
 pkgs/by-name/en/ente-web/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
index a5535aec1d7a..d02e60da6858 100644
--- a/pkgs/by-name/en/ente-web/package.nix
+++ b/pkgs/by-name/en/ente-web/package.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
   # See: https://github.com/ente-io/ente/blob/main/web/apps/photos/.env
   env = extraBuildEnv;
 
-  postPatch = [
+  postPatch =
     # Use our `wasm-pack` binary, rather than the Node version, which is
     # just a wrapper that tries to download the actual binary
     ''
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail "wasm-pack " ${lib.escapeShellArg "${wasm-pack}/bin/wasm-pack "}
     ''
     # Replace hardcoded ente.io urls if desired
-    (lib.optionalString (enteMainUrl != null) ''
+    + lib.optionalString (enteMainUrl != null) ''
       substituteInPlace \
         apps/payments/src/services/billing.ts \
         apps/photos/src/pages/shared-albums.tsx \
@@ -91,8 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
       substituteInPlace \
         apps/accounts/src/pages/index.tsx \
         --replace-fail "https://web.ente.io" ${lib.escapeShellArg enteMainUrl}
-    '')
-  ];
+    '';
 
   yarnBuildScript = "build:${enteApp}";
   installPhase =
