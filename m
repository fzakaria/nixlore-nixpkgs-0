From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] typescript-go: update repository
Date: Fri, 04 Sep 2026 21:00:42 +0000
Message-ID: <560009.patch.d9191b75771c@nixpkgs.nixlore.dev>
In-Reply-To: <560009@nixpkgs.nixlore.dev>
References: <560009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560009/commits/d9191b75771c1e191fa423c92c11b093f509202b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The typescript-go repository was archived in early September 2026,
and the announcement was merged two weeks ago:
* https://web.archive.org/web/20260902083209/https://github.com/microsoft/typescript-go
* https://github.com/microsoft/typescript-go/commit/89d5d5b2849a0db0957065889ca58536fa6d2e4a

The directory structure changed in the new repository,
so we need to add modRoot.

(cherry picked from commit f871473cccced94c939db18962f4b5f922762b35)
---
 pkgs/by-name/ty/typescript-go/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
index dedb43a35802..47b55c9086d0 100644
--- a/pkgs/by-name/ty/typescript-go/package.nix
+++ b/pkgs/by-name/ty/typescript-go/package.nix
@@ -20,12 +20,13 @@ buildGoModule (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "microsoft";
-    repo = "typescript-go";
-    tag = "typescript/v${finalAttrs.version}";
-    hash = "sha256-fRejdQSwaxSS2pjHrbJO2CQgZS5lWJmBNEM/TgbJTJ8=";
-    fetchSubmodules = false;
+    repo = "typescript";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-j1AY4sf/Jb6uwOah35lrYooc7BnSeaZ2NO6Fx1zMj60=";
   };
 
+  modRoot = "tsc";
+
   vendorHash = "sha256-q6dMb2ab4uZ3GTrcA7v2JzfmOM+ZzBcJN6gKOpLfM/k=";
 
   ldflags = [
@@ -53,7 +54,7 @@ buildGoModule (finalAttrs: {
       (nix-update-script {
         extraArgs = [
           "--use-github-releases"
-          "--version-regex=^typescript/v([\\d.]+)$"
+          "--version-regex=^v([\\d.]+)$"
           "--src-only"
         ];
       })
@@ -67,7 +68,7 @@ buildGoModule (finalAttrs: {
         ];
         text = ''
           new_src="$(nix-build --attr 'pkgs.typescript-go.src' --no-out-link)"
-          new_go_major_minor="$(grep --only-matching --perl-regexp '^go \K([0-9]+\.[0-9]+)' "$new_src/go.mod")"
+          new_go_major_minor="$(grep --only-matching --perl-regexp '^go \K([0-9]+\.[0-9]+)' "$new_src/tsc/go.mod")"
           sed -i -E "s/buildGo[0-9]+Module/buildGo''${new_go_major_minor//./}Module/g" '${toString ./package.nix}'
         '';
       }))
@@ -81,8 +82,8 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Go implementation of TypeScript";
-    homepage = "https://github.com/microsoft/typescript-go";
-    changelog = "https://github.com/microsoft/typescript-go/releases/tag/typescript/v${finalAttrs.version}";
+    homepage = "https://github.com/microsoft/typescript";
+    changelog = "https://github.com/microsoft/typescript/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       kachick
