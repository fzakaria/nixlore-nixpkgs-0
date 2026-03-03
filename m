From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission_4: 4.1.0 -> 4.1.1
Date: Tue, 03 Mar 2026 13:33:18 +0000
Message-ID: <496217.patch.687fb8298a13@nixpkgs.nixlore.dev>
In-Reply-To: <496217@nixpkgs.nixlore.dev>
References: <496217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496217/commits/687fb8298a13e02df43d093dbe7fa9f0c681c16c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1bafdab7d4666bf7a3145a456599aae547b4f55e)
---
 pkgs/applications/networking/p2p/transmission/4.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
index 38c48050e413..dc0536fcf642 100644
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
@@ -65,13 +64,13 @@ let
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
 
@@ -99,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Excluding gtest since it is hardcoded to vendored version. The rest of the listed libraries are not packaged.
     pushd third-party
     for f in *; do
-        if [[ ! $f =~ googletest|wildmat|wide-integer|jsonsl ]]; then
+        if [[ ! $f =~ googletest|wildmat|wide-integer|jsonsl|madler-crcany ]]; then
             rm -r "$f"
         fi
     done
@@ -126,7 +125,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     curl
-    crc32c
     dht
     fast-float
     fmt
