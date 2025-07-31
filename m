From: "Picnoir" <picnoir@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsncd: 1.5.1 -> 1.5.2
Date: Thu, 31 Jul 2025 09:32:29 +0000
Message-ID: <429795.patch.9d0d5b874b6f@nixpkgs.nixlore.dev>
In-Reply-To: <429795@nixpkgs.nixlore.dev>
References: <429795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429795/commits/9d0d5b874b6f768da8cca7138a8e263eae95ca7a
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can remove the big endian test barrier, it's been fixed upstream by
https://github.com/twosigma/nsncd/pull/161.
---
 pkgs/by-name/ns/nsncd/package.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ns/nsncd/package.nix b/pkgs/by-name/ns/nsncd/package.nix
index 89f9a0e86995..5325dd9f4b85 100644
--- a/pkgs/by-name/ns/nsncd/package.nix
+++ b/pkgs/by-name/ns/nsncd/package.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  version = "1.5.1";
+  version = "1.5.2";
 in
 
 rustPlatform.buildRustPackage {
@@ -18,11 +18,11 @@ rustPlatform.buildRustPackage {
   src = fetchFromGitHub {
     owner = "twosigma";
     repo = "nsncd";
-    rev = "v${version}";
-    hash = "sha256-0cFCX5pKvYv6yr4+X5kXGz8clNi/LYndFtHaxSmHN+I=";
+    tag = "v${version}";
+    hash = "sha256-HNg2pf6dUQW95B8x/xWa53+GZVWzpTMRVeqWT3dp/M8=";
   };
 
-  cargoHash = "sha256-9M8Y0WwXFlrpRleSQPYDpnjNnxKGvrtO6Istl9qM30M=";
+  cargoHash = "sha256-kjxRhrgKPLCKWc3/gOvdcmQX7IdxFLuwcV7DRZIte78=";
 
   checkFlags = [
     # Relies on the test environment to be able to resolve "localhost"
@@ -36,13 +36,6 @@ rustPlatform.buildRustPackage {
     "--skip=handlers::test::test_handle_getservbyport_port"
     "--skip=handlers::test::test_handle_getservbyport_port_proto"
     "--skip=handlers::test::test_handle_getservbyport_port_proto_aliases"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isBigEndian [
-    # Expected serialisation output in tests doesn't account for endianness differences
-    # https://github.com/twosigma/nsncd/issues/160
-    "--skip=handlers::test::test_hostent_serialization"
-    "--skip=handlers::test::test_innetgroup_serialization_in_group"
-    "--skip=handlers::test::test_netgroup_serialization"
   ];
 
   meta = with lib; {
