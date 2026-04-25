From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] attic-client: build against nix_2_31
Date: Sat, 25 Apr 2026 11:05:38 +0000
Message-ID: <513339.patch.1de5bf33d891@nixpkgs.nixlore.dev>
In-Reply-To: <513339@nixpkgs.nixlore.dev>
References: <513339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513339/commits/1de5bf33d891f2761a5f238b24332b69ef43adfc
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix_2_28 has been removed. Apply the upstream-submitted patch
(https://github.com/zhaofengli/attic/pull/332) that adds the C++23
flag, the split store-open.hh/globals.hh includes and the
StoreReference::Params type required by Nix >= 2.29/2.31.

attic-server does not link against libnixstore and is unchanged.
---
 pkgs/by-name/at/attic-client/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/at/attic-client/package.nix b/pkgs/by-name/at/attic-client/package.nix
index 2488f2473f25..db8cec54c423 100644
--- a/pkgs/by-name/at/attic-client/package.nix
+++ b/pkgs/by-name/at/attic-client/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  fetchpatch,
   nixVersions,
   nixosTests,
   boost,
@@ -16,7 +17,7 @@ let
   # Only the attic-client crate builds against the Nix C++ libs
   # This derivation is also used to build the server
   needNixInclude = lib.elem "attic-client" crates;
-  nix = nixVersions.nix_2_28;
+  nix = nixVersions.nix_2_31;
 in
 
 rustPlatform.buildRustPackage {
@@ -30,6 +31,17 @@ rustPlatform.buildRustPackage {
     hash = "sha256-0nZlCCDC5PfndsQJXXtcyrtrfW49I3KadGMDlutzaGU=";
   };
 
+  patches = lib.optionals needNixInclude [
+    # Nix >= 2.29 moved openStore/settings into separate headers and the
+    # 2.31 public headers require C++23.
+    # https://github.com/zhaofengli/attic/pull/332
+    (fetchpatch {
+      name = "nix-2.31-compat.patch";
+      url = "https://github.com/zhaofengli/attic/commit/fcfda42868c29f697503e666c009ab3ae4d95e5a.patch";
+      hash = "sha256-rc8I6YnMsMXx8MbI4Xf0gLBea9COnAA8IzUyaqw4TyI=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     installShellFiles
