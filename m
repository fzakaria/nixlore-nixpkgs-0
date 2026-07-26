From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] n8n: use sqlite from nixpkgs
Date: Sun, 26 Jul 2026 10:07:24 +0000
Message-ID: <545901.patch.a2abf0ea7ffc@nixpkgs.nixlore.dev>
In-Reply-To: <545901@nixpkgs.nixlore.dev>
References: <545901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545901/commits/a2abf0ea7ffcf887f5b246782758e2e17ccbd8e3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b0f3e5a22add62f93a7acc86c90e9be17a01dc5a)
---
 pkgs/by-name/n8/n8n/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index ea6aa1b83e0c..9272b3507af9 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -14,6 +14,7 @@
   libkrb5,
   libmongocrypt,
   libpq,
+  sqlite,
   dart-sass,
   makeWrapper,
 }:
@@ -60,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     libkrb5
     libmongocrypt
     libpq
+    sqlite
   ];
 
   buildPhase = ''
@@ -70,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'compilerCommand = (() => {' 'compilerCommand = (() => { return ["${lib.getExe dart-sass}"];'
 
     pushd packages/cli/node_modules/sqlite3
-    node-gyp rebuild
+    npm_config_sqlite=${lib.getDev sqlite} node-gyp rebuild
     popd
 
     # TODO: use deploy after resolved https://github.com/pnpm/pnpm/issues/5315
