From: "sinavir" <sinavir@sinavir.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grist-core: 1.7.20 -> 1.7.21
Date: Wed, 21 Oct 2026 07:50:02 +0000
Message-ID: <576730.patch.fe1eb06e26bc@nixpkgs.nixlore.dev>
In-Reply-To: <576730@nixpkgs.nixlore.dev>
References: <576730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576730/commits/fe1eb06e26bc9e10dff65b86d5bfdedf84a414c5
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grist-core/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
index 5fb8c4553100..b24574d66380 100644
--- a/pkgs/by-name/gr/grist-core/package.nix
+++ b/pkgs/by-name/gr/grist-core/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (
     enterprise = fetchGristEnterprise {
       gristSrc = finalAttrs.src;
       inherit (finalAttrs) version;
-      hash = "sha256-fAi0qCfNPH+w51EmsaecS1y0aP4vx2kYK9hS5UQHIA8=";
+      hash = "sha256-m/kYML0Mk8AmoLQeKQ0TA1vcYZ7lukjyf/yQ8toy2ng=";
       offlineCacheHash = "sha256-oMLNZZolY9Wg4DwJyYPDL6K28aEyWcXS9ivnzCuYcS0=";
     };
 
@@ -66,14 +66,14 @@ stdenv.mkDerivation (
   in
   {
     pname = "grist-core";
-    version = "1.7.20";
+    version = "1.7.21";
     __structuredAttrs = true;
 
     src = fetchFromGitHub {
       owner = "gristlabs";
       repo = "grist-core";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-umLdlxC0YBhhb17XMDVOeSNVJqkO9+DFwaHP3Sq3rWw=";
+      hash = "sha256-Hj96QRJx1O98UowuDw/iwViPnToUisWjx/m0ujIryAE=";
     };
 
     offlineCache = fetchYarnDeps {
@@ -189,7 +189,7 @@ stdenv.mkDerivation (
 
       mkdir -p "$out/grist-core"
 
-      cp -r {_build,node_modules,plugins,sandbox,static,bower_components} "$out/grist-core"
+      cp -r {_build,assets,node_modules,plugins,sandbox,static,bower_components} "$out/grist-core"
       ${lib.optionalString enterpriseEdition ''
         mkdir -p "$out/grist-core/ext"
         cp -r ext/assets "$out/grist-core/ext/"
