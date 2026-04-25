From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nix-heuristic-gc: mark broken after nixComponents_2_30 removal
Date: Sat, 25 Apr 2026 11:05:44 +0000
Message-ID: <513339.patch.b8d6f4a5eb7b@nixpkgs.nixlore.dev>
In-Reply-To: <513339@nixpkgs.nixlore.dev>
References: <513339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513339/commits/b8d6f4a5eb7b0279992681607071fcf34d45e4ee
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

src/main.cpp uses nix::settings/Store::getUri and builds with C++20,
none of which is compatible with the Nix 2.31 headers.
---
 pkgs/by-name/ni/nix-heuristic-gc/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-heuristic-gc/package.nix b/pkgs/by-name/ni/nix-heuristic-gc/package.nix
index eccd9bd55aef..7ae8994658f2 100644
--- a/pkgs/by-name/ni/nix-heuristic-gc/package.nix
+++ b/pkgs/by-name/ni/nix-heuristic-gc/package.nix
@@ -20,12 +20,12 @@ python3Packages.buildPythonPackage rec {
 
   # NIX_SYSTEM suggested at
   # https://github.com/NixOS/nixpkgs/issues/386184#issuecomment-2692433531
-  env.NIX_SYSTEM = nixVersions.nixComponents_2_30.nix-store.stdenv.hostPlatform.system;
+  env.NIX_SYSTEM = nixVersions.nixComponents_2_31.nix-store.stdenv.hostPlatform.system;
 
   buildInputs = [
     boost
-    nixVersions.nixComponents_2_30.nix-store
-    nixVersions.nixComponents_2_30.nix-main
+    nixVersions.nixComponents_2_31.nix-store
+    nixVersions.nixComponents_2_31.nix-main
     python3Packages.pybind11
     python3Packages.setuptools
   ];
@@ -50,5 +50,8 @@ python3Packages.buildPythonPackage rec {
       ris
       me-and
     ];
+    # Uses nix::settings/Store::getUri and builds with C++20, all of which
+    # were removed/changed in Nix 2.31.
+    broken = true;
   };
 }
