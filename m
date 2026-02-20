From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission_4: 4.1.0 -> 4.1.1
Date: Fri, 20 Feb 2026 13:11:52 +0000
Message-ID: <492458.patch.1bafdab7d466@nixpkgs.nixlore.dev>
In-Reply-To: <492458@nixpkgs.nixlore.dev>
References: <492458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492458/commits/1bafdab7d4666bf7a3145a456599aae547b4f55e
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/transmission/4.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
index 518bce1933be..532bfd1f9450 100644
--- a/pkgs/applications/networking/p2p/transmission/4.nix
+++ b/pkgs/applications/networking/p2p/transmission/4.nix
@@ -22,7 +22,6 @@
   fmt,
   libpsl,
   miniupnpc,
-  crc32c,
   dht,
   libnatpmp,
   libiconv,
@@ -48,7 +47,6 @@ let
 
   apparmorRules = apparmorRulesFromClosure { name = "transmission-daemon"; } (
     [
-      crc32c
       curl
       libdeflate
       libevent
@@ -66,13 +64,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "transmission";
-  version = "4.1.0";
+  version = "4.1.1";
 
   src = fetchFromGitHub {
     owner = "transmission";
     repo = "transmission";
     tag = finalAttrs.version;
-    hash = "sha256-glmwa06+jCyL9G2Rc58Yrvzo+/6Qu3bqwqy02RWgG64=";
+    hash = "sha256-c3BOQ25xWIj4bLDQDnfzw9ZyuPemyHrK2Ua0jbOSuOw=";
     fetchSubmodules = true;
   };
 
@@ -99,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Excluding gtest since it is hardcoded to vendored version. The rest of the listed libraries are not packaged.
     pushd third-party
     for f in *; do
-        if [[ ! $f =~ googletest|wildmat|wide-integer|jsonsl ]]; then
+        if [[ ! $f =~ googletest|wildmat|wide-integer|jsonsl|madler-crcany ]]; then
             rm -r "$f"
         fi
     done
@@ -126,7 +124,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     curl
-    crc32c
     dht
     fast-float
     fmt
