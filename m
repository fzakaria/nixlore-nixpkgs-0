From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] grails: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:23:46 +0000
Message-ID: <600699.patch.2b409abbf9ba@nixpkgs.nixlore.dev>
In-Reply-To: <600699@nixpkgs.nixlore.dev>
References: <600699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600699/commits/2b409abbf9baf78a02905dc7c3ef127f67bba52b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/grails/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/web/grails/default.nix b/pkgs/development/web/grails/default.nix
index 1747917d053b..f21b9debea6f 100644
--- a/pkgs/development/web/grails/default.nix
+++ b/pkgs/development/web/grails/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   unzip,
   # If jdk is null, require JAVA_HOME in runtime environment, else store
   # JAVA_HOME=${jdk.home} into grails.
@@ -32,8 +33,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-BM3fxmf86o+Ob63bE9aSCBh2MlkIS4AsYj7CZr/PVWU=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ unzip ];
 
+  # Shebang of grails
+  buildInputs = [ bashNonInteractive ];
+
   dontBuild = true;
 
   installPhase = ''
