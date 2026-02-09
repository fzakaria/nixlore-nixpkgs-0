From: "hellwolf" <hellwolf@freehell.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] echidna: 2.2.7 -> 2.3.1
Date: Mon, 09 Feb 2026 21:54:34 +0000
Message-ID: <488875.patch.dbde82cb02dc@nixpkgs.nixlore.dev>
In-Reply-To: <488875@nixpkgs.nixlore.dev>
References: <488875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488875/commits/dbde82cb02dc66524621aab2026c81d354744eaf
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/echidna/package.nix | 42 ++++++++++++-----------------
 1 file changed, 17 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/ec/echidna/package.nix b/pkgs/by-name/ec/echidna/package.nix
index bb3db8743a1c..e23895064382 100644
--- a/pkgs/by-name/ec/echidna/package.nix
+++ b/pkgs/by-name/ec/echidna/package.nix
@@ -11,32 +11,28 @@
 
 haskellPackages.mkDerivation rec {
   pname = "echidna";
-  version = "2.2.7";
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     owner = "crytic";
     repo = "echidna";
     tag = "v${version}";
-    sha256 = "sha256-rDtxyUpWfdMvS5BY1y8nydkQk/eCdmtjCqGJ+I4vy0I=";
+    sha256 = "sha256-Zopkqc01uUccJzdjP+qmHHZzB2iXK0U0fQi6EhgCRKg=";
   };
 
   isExecutable = true;
 
-  patches = [
-    # Fix build with GHC 9.10
-    # https://github.com/crytic/echidna/pull/1446
-    (fetchpatch {
-      url = "https://github.com/crytic/echidna/commit/1b498bdb8c86d8297aa34de8f48b6dce2f4dd84d.patch";
-      hash = "sha256-JeKPv2Q2gIt1XpI81XPFu80/x8QcOI4k1QN/mTf+bqk=";
-    })
-  ];
-
   buildTools = with haskellPackages; [
     hpack
+    makeWrapper
   ];
 
+  prePatch = ''
+    hpack
+  '';
+
   executableHaskellDepends = with haskellPackages; [
-    # base dependencies
+    # package.yml/dependencies
     aeson
     base
     containers
@@ -45,9 +41,9 @@ haskellPackages.mkDerivation rec {
     MonadRandom
     mtl
     text
-    # library dependencies
+    # package.yml/library.dependencies
     ansi-terminal
-    async
+    array
     base16-bytestring
     binary
     brick
@@ -58,11 +54,14 @@ haskellPackages.mkDerivation rec {
     exceptions
     extra
     filepath
+    Glob
     hashable
     html-conduit
     html-entities
     http-conduit
     ListLike
+    mcp-server
+    mustache
     optics
     optics-core
     process
@@ -71,19 +70,22 @@ haskellPackages.mkDerivation rec {
     semver
     signal
     split
+    stm
     strip-ansi-escape
     time
     unliftio
+    unliftio-core
     utf8-string
     vector
     vty
     vty-crossplatform
     wai-extra
     warp
+    wreq
     word-wrap
     xml-conduit
     yaml
-    # executable dependencies
+    # package.yml/ecutable.echidna.dependencies
     code-page
     filepath
     hashable
@@ -92,14 +94,6 @@ haskellPackages.mkDerivation rec {
     with-utf8
   ];
 
-  executableToolDepends = [
-    makeWrapper
-  ];
-
-  prePatch = ''
-    hpack
-  '';
-
   postInstall =
     with haskellPackages;
     # https://github.com/NixOS/nixpkgs/pull/304352
@@ -127,6 +121,4 @@ haskellPackages.mkDerivation rec {
   ];
   platforms = lib.platforms.unix;
   mainProgram = "echidna";
-  # Fails to build since https://hydra.nixos.org/build/313316669/nixlog/2
-  broken = true;
 }
