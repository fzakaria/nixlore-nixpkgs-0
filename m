From: "Firelight Flagboy" <firelight.flagboy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heroku: 11.0.0 -> 11.11.0
Date: Thu, 20 Aug 2026 09:51:29 +0000
Message-ID: <554643.patch.8090d142aef8@nixpkgs.nixlore.dev>
In-Reply-To: <554643@nixpkgs.nixlore.dev>
References: <554643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554643/commits/8090d142aef880132d9907019fe2aea2a87c3499
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version (11.0.0) contain [a bug that prevent using the subcommands `data:maintenances:*`](https://github.com/heroku/cli/issues/3608)

- Since [11.0.1](https://github.com/heroku/cli/releases/tag/v11.0.1): The shebang of `run` was changed to use `env -S node ...`
- Since [11.0.2](https://github.com/heroku/cli/releases/tag/v11.0.2): `run` exec was renamed to `run.js`
---
 pkgs/by-name/he/heroku/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/he/heroku/package.nix b/pkgs/by-name/he/heroku/package.nix
index 3fd0a77e3e32..bb4c95a14c25 100644
--- a/pkgs/by-name/he/heroku/package.nix
+++ b/pkgs/by-name/he/heroku/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation {
   pname = "heroku";
-  version = "11.0.0";
+  version = "11.11.0";
 
   src = fetchzip {
-    url = "https://cli-assets.heroku.com/versions/11.0.0/a6e2188/heroku-v11.0.0-a6e2188-linux-x64.tar.xz";
-    hash = "sha256-kmshQ3QUcY4CLRFXHaOa7Y+wu8O5POL5+cGr7TyG5qg=";
+    url = "https://cli-assets.heroku.com/versions/11.11.0/052296c/heroku-v11.11.0-052296c-linux-x64.tar.xz";
+    hash = "sha256-p+TqmTh+Dyb71zf1eO0llVopn/Fof4r5cNWMj8yIUto=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -23,9 +23,9 @@ stdenv.mkDerivation {
   installPhase = ''
     mkdir -p $out/share/heroku $out/bin
     cp -pr * $out/share/heroku
-    substituteInPlace $out/share/heroku/bin/run \
-      --replace "/usr/bin/env node" "${nodejs}/bin/node"
-    makeWrapper $out/share/heroku/bin/run $out/bin/heroku \
+    substituteInPlace $out/share/heroku/bin/run.js \
+      --replace "/usr/bin/env -S node" "${nodejs}/bin/node"
+    makeWrapper $out/share/heroku/bin/run.js $out/bin/heroku \
       --set HEROKU_DISABLE_AUTOUPDATE 1
   '';
 
