From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] rakudo: clean up
Date: Fri, 29 Aug 2025 04:28:05 +0000
Message-ID: <438120.patch.3def4d59ac60@nixpkgs.nixlore.dev>
In-Reply-To: <438120@nixpkgs.nixlore.dev>
References: <438120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438120/commits/3def4d59ac60174f272bb4f7d7c461d0df8073fa
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/rakudo/default.nix           | 20 ++++++-------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/interpreters/rakudo/default.nix b/pkgs/development/interpreters/rakudo/default.nix
index 416255a90d9d..51a9537647c7 100644
--- a/pkgs/development/interpreters/rakudo/default.nix
+++ b/pkgs/development/interpreters/rakudo/default.nix
@@ -2,15 +2,12 @@
   stdenv,
   fetchFromGitHub,
   perl,
-  icu,
-  zlib,
-  gmp,
   lib,
   nqp,
   removeReferencesTo,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rakudo";
   version = "2025.06.1";
 
@@ -18,23 +15,17 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "rakudo";
     repo = "rakudo";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-cofiX6VHHeki8GQcMamDyPYoVMUKiuhKVz8Gh8L9qu0=";
     fetchSubmodules = true;
   };
 
   nativeBuildInputs = [ removeReferencesTo ];
 
-  buildInputs = [
-    icu
-    zlib
-    gmp
-    perl
-  ];
-  configureScript = "perl ./Configure.pl";
+  configureScript = "${lib.getExe perl} ./Configure.pl";
   configureFlags = [
     "--backends=moar"
-    "--with-nqp=${nqp}/bin/nqp"
+    "--with-nqp=${lib.getExe nqp}"
   ];
 
   disallowedReferences = [ stdenv.cc.cc ];
@@ -52,5 +43,6 @@ stdenv.mkDerivation rec {
       sgo
       prince213
     ];
+    mainProgram = "rakudo";
   };
-}
+})
