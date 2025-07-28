From: "Daniel Laing" <daniel@daniellaing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mealie: Use `writableTmpDirAsHomeHook`
Date: Mon, 28 Jul 2025 12:43:20 +0000
Message-ID: <429078.patch.a2056bcc6c3a@nixpkgs.nixlore.dev>
In-Reply-To: <429078@nixpkgs.nixlore.dev>
References: <429078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429078/commits/a2056bcc6c3aa0322aa27a05cb42798ff7b46c8a
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mealie/mealie-frontend.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/mealie/mealie-frontend.nix b/pkgs/by-name/me/mealie/mealie-frontend.nix
index 444e0eac309f..75bac29f308f 100644
--- a/pkgs/by-name/me/mealie/mealie-frontend.nix
+++ b/pkgs/by-name/me/mealie/mealie-frontend.nix
@@ -8,6 +8,7 @@ src: version:
   fixup-yarn-lock,
   stdenv,
   yarn,
+  writableTmpDirAsHomeHook,
 }:
 let
   nodejs = nodePackages_latest.nodejs;
@@ -26,6 +27,7 @@ stdenv.mkDerivation {
     fixup-yarn-lock
     nodejs
     (yarn.override { inherit nodejs; })
+    writableTmpDirAsHomeHook
   ];
 
   configurePhase = ''
@@ -33,7 +35,6 @@ stdenv.mkDerivation {
 
     sed -i 's+"@nuxt/fonts",+// NUXT FONTS DISABLED+g' nuxt.config.ts
 
-    export HOME=$(mktemp -d)
     yarn config --offline set yarn-offline-mirror "$yarnOfflineCache"
     fixup-yarn-lock yarn.lock
     yarn install --frozen-lockfile --offline --no-progress --non-interactive
