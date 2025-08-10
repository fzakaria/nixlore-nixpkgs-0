From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] agdaPackages.cubical: 0.8 -> 0.9
Date: Sun, 10 Aug 2025 10:35:49 +0000
Message-ID: <432489.patch.b4ff9b540c2f@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489/commits/b4ff9b540c2fc348075a6b0b57030e02740e121b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/agda/cubical/releases/tag/v0.9
---
 pkgs/development/libraries/agda/cubical/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
index 72bb3c3a501d..2e08044738ae 100644
--- a/pkgs/development/libraries/agda/cubical/default.nix
+++ b/pkgs/development/libraries/agda/cubical/default.nix
@@ -6,21 +6,15 @@
 
 mkDerivation rec {
   pname = "cubical";
-  version = "0.8";
+  version = "0.9";
 
   src = fetchFromGitHub {
     repo = pname;
     owner = "agda";
     rev = "v${version}";
-    hash = "sha256-KwwN2g2naEo4/rKTz2L/0Guh5LxymEYP53XQzJ6eMjM=";
+    hash = "sha256-Lmzofq2rKFmfsAoH3zIFB2QLeUhFmIO44JsF+dDrubw=";
   };
 
-  postPatch = ''
-    # This imports the Everything files, which we don't generate.
-    # TODO: remove for the next release
-    rm -rf Cubical/README.agda Cubical/Talks/EPA2020.agda
-  '';
-
   meta = with lib; {
     description = "A cubical type theory library for use with the Agda compiler";
     homepage = src.meta.homepage;
