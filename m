From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grafana: Reduce output size by deleting tsx files
Date: Wed, 14 Oct 2026 08:29:28 +0000
Message-ID: <573934.patch.9ca2e8066499@nixpkgs.nixlore.dev>
In-Reply-To: <573934@nixpkgs.nixlore.dev>
References: <573934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573934/commits/9ca2e8066499e9a41c0bdfdf718934eb984ef3a1
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove subPackages that don't exist anymore and a node script
that's been deprecated.
---
 pkgs/by-name/gr/grafana/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grafana/package.nix b/pkgs/by-name/gr/grafana/package.nix
index c86e3013a2ef..5ba1f85966d8 100644
--- a/pkgs/by-name/gr/grafana/package.nix
+++ b/pkgs/by-name/gr/grafana/package.nix
@@ -25,8 +25,6 @@ buildGoModule (finalAttrs: {
 
   subPackages = [
     "pkg/cmd/grafana"
-    "pkg/cmd/grafana-server"
-    "pkg/cmd/grafana-cli"
   ];
 
   src = fetchFromGitHub {
@@ -119,7 +117,6 @@ buildGoModule (finalAttrs: {
 
     # Workaround for https://github.com/nrwl/nx/issues/22445
     faketty yarn run build
-    yarn run plugins:build-bundled
   '';
 
   ldflags = [
@@ -141,6 +138,8 @@ buildGoModule (finalAttrs: {
   postInstall = ''
     mkdir -p $out/share/grafana
     cp -r public conf $out/share/grafana/
+    find "$out/share/grafana/public" -type d -name node_modules -prune -exec rm -rf {} +
+    find "$out/share/grafana/public" -type f \( -name "*.ts" -o -name "*.tsx" -o -name "*.snap" \) -delete
   '';
 
   postFixup = ''
