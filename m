From: "David Wolff" <nixpkgs@dav.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lldap: call runHook in buildPhase and installPhase
Date: Mon, 15 Sep 2025 04:58:46 +0000
Message-ID: <443064.patch.dbac71aff0f3@nixpkgs.nixlore.dev>
In-Reply-To: <443064@nixpkgs.nixlore.dev>
References: <443064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443064/commits/dbac71aff0f3aa9235061e824b861c726afe9fbd
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/lldap/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ll/lldap/package.nix b/pkgs/by-name/ll/lldap/package.nix
index e14a5d130be4..2c606a7bd26d 100644
--- a/pkgs/by-name/ll/lldap/package.nix
+++ b/pkgs/by-name/ll/lldap/package.nix
@@ -76,15 +76,23 @@ let
       ];
 
       buildPhase = ''
+        runHook preBuild
+
         HOME=`pwd` ./app/build.sh
+
+        runHook postBuild
       '';
 
       installPhase = ''
+        runHook preInstall
+
         mkdir -p $out
         cp -R app/{pkg,static} $out/
         cp app/index_local.html $out/index.html
         cp -R ${staticAssets finalAttrs.src}/* $out/static
         rm $out/static/libraries.txt $out/static/fonts/fonts.txt
+
+        runHook postInstall
       '';
 
       doCheck = false;
