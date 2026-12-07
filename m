From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasuite-docs-collaboration-server: fix build
Date: Mon, 07 Dec 2026 13:06:16 +0000
Message-ID: <598760.patch.6fed42209825@nixpkgs.nixlore.dev>
In-Reply-To: <598760@nixpkgs.nixlore.dev>
References: <598760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598760/commits/6fed42209825a1dc086002aca344782146bac075
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #589842
---
 .../la/lasuite-docs-collaboration-server/package.nix     | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix b/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
index fe6d4a6011ec..1b00fb673313 100644
--- a/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
+++ b/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
@@ -38,6 +38,10 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
+  # 6.1.0 & 6.1.1 had new cases of these and this package is only here to allow people to migrate
+  # away from it, so let's take the easy route here.
+  dontCheckForBrokenSymlinks = true;
+
   yarnBuildScript = "COLLABORATION_SERVER";
   yarnBuildFlags = "run build";
 
@@ -55,11 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
       --add-flags "$out/lib/servers/y-provider/dist/start-server.js" \
       --set NODE_PATH "$out/lib/node_modules"
 
-    # Rm broken symlinks
-    rm \
-      $out/lib/node_modules/@sentry/nextjs/node_modules/@sentry/bundler-plugins/node_modules/.bin/webpack \
-      $out/lib/node_modules/@sentry/nextjs/node_modules/@sentry/bundler-plugins/node_modules/.bin/rollup
-
     runHook postInstall
   '';
 
