From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boringssl: 0.20261020.0 -> 0.20261105.0
Date: Sat, 07 Nov 2026 19:20:23 +0000
Message-ID: <584651.patch.eabca51a2084@nixpkgs.nixlore.dev>
In-Reply-To: <584651@nixpkgs.nixlore.dev>
References: <584651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584651/commits/eabca51a2084dcc2ee4d66db083658b65d1c4daf
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boringssl/package.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/boringssl/package.nix b/pkgs/by-name/bo/boringssl/package.nix
index 501c428aeae1..29c2511e4ca1 100644
--- a/pkgs/by-name/bo/boringssl/package.nix
+++ b/pkgs/by-name/bo/boringssl/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchgit,
+  fetchpatch,
   cmake,
   ninja,
   perl,
@@ -13,14 +14,28 @@
 # reference: https://boringssl.googlesource.com/boringssl/+/refs/tags/0.20250818.0/BUILDING.md
 stdenv.mkDerivation (finalAttrs: {
   pname = "boringssl";
-  version = "0.20261020.0";
+  version = "0.20261105.0";
 
   src = fetchgit {
     url = "https://boringssl.googlesource.com/boringssl";
     tag = finalAttrs.version;
-    hash = "sha256-PKIXmxdr8DtYuz54vxxrSNy3qNYakFoGByoTTAHCB08=";
+    hash = "sha256-/0V/4R4opWgHOA75IIEAXRFgzHu8QzmmuVrCj/WdJ/w=";
   };
 
+  patches = [
+    # Revert https://boringssl-review.googlesource.com/c/boringssl/+/104808 to restore
+    # compatibility with the Rust boring-sys crate (as used by dependant packages in nixpkgs).
+    # The change moved the SHA wrapper functions to `inline static` header functions for better
+    # MSVC compatibility, which in turn breaks Rust FFI.
+    (fetchpatch {
+      name = "boringssl-revert-inline-sha-functions.patch";
+      url = "https://boringssl.googlesource.com/boringssl/+/77cb16a15b27beefab1e1284064a4d99895ef230^!?format=TEXT";
+      decode = "base64 -d";
+      revert = true;
+      hash = "sha256-UMVOxHtif9xlGs/6xLwmbohkkqnc5OPjkYktYlE+TEg=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja
