From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] importNpmLock.buildNodeModules: Preserve workspaces' `package.json` files
Date: Fri, 22 May 2026 07:30:41 +0000
Message-ID: <522939.patch.e4737f9bc4a9@nixpkgs.nixlore.dev>
In-Reply-To: <522939@nixpkgs.nixlore.dev>
References: <522939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522939/commits/e4737f9bc4a9fe5c6be1d7284735e39f427a8ba2
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes `npmConfigHook` produce a `node_modules` directory which works for all workspaces.
---
 pkgs/build-support/node/import-npm-lock/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
index e52f10a9cd40..37d7f6afd716 100644
--- a/pkgs/build-support/node/import-npm-lock/default.nix
+++ b/pkgs/build-support/node/import-npm-lock/default.nix
@@ -190,6 +190,7 @@ lib.fix (self: {
       # Backwards compatibility: if derivationArgs contains passAsFile,
       # we can't force structuredAttrs here yet.
       __structuredAttrs = !(derivationArgs ? passAsFile);
+      workspaces = lib.optionals (npmRoot != null) (package.workspaces or [ ]);
     in
     stdenv.mkDerivation (
       {
@@ -210,6 +211,7 @@ lib.fix (self: {
           mkdir $out
           cp package.json $out/
           cp package-lock.json $out/
+          ${lib.concatMapStringsSep "\n" (w: "cp -R ${w} $out/") workspaces}
           [[ -d node_modules ]] && mv node_modules $out/
           runHook postInstall
         '';
@@ -237,6 +239,11 @@ lib.fix (self: {
                 cp --no-preserve=mode "$packageLockPath" package-lock.json
               ''
           )
+          + ''
+            ${lib.concatMapStringsSep "\n" (
+              w: "install --mode ugo=r -Dt ${w} ${npmRoot}/${w}/package.json"
+            ) workspaces}
+          ''
           + derivationArgs.postPatch or "";
 
         inherit __structuredAttrs;
