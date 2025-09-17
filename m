From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryfs: 0.11.4 -> 1.0.1
Date: Wed, 17 Sep 2025 18:16:37 +0000
Message-ID: <443822.patch.967f74d00b26@nixpkgs.nixlore.dev>
In-Reply-To: <443822@nixpkgs.nixlore.dev>
References: <443822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443822/commits/967f74d00b26bcc4ccf7c047dee68b57b0315c1c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build with cmake 4
---
 pkgs/by-name/cr/cryfs/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/cr/cryfs/package.nix b/pkgs/by-name/cr/cryfs/package.nix
index a72838a1b53e..6329a679b585 100644
--- a/pkgs/by-name/cr/cryfs/package.nix
+++ b/pkgs/by-name/cr/cryfs/package.nix
@@ -8,23 +8,22 @@
   boost,
   curl,
   fuse,
+  gtest,
   openssl,
   range-v3,
   spdlog,
-  # cryptopp and gtest on standby - using the vendored ones for now
-  # see https://github.com/cryfs/cryfs/issues/369
   llvmPackages,
 }:
 
 stdenv.mkDerivation rec {
   pname = "cryfs";
-  version = "0.11.4";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "cryfs";
     repo = "cryfs";
     rev = version;
-    hash = "sha256-OkJhLg+YzS3kDhlpUQe9A+OiVBPG/iKs6OU7aKFJ5wY=";
+    hash = "sha256-QzxJUh6nD6243x443b0tIb1v2Zs8jRUk8IVarNqs47M=";
   };
 
   postPatch = ''
@@ -59,20 +58,19 @@ stdenv.mkDerivation rec {
     boost
     curl
     fuse
+    gtest
     openssl
     range-v3
     spdlog
   ]
   ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
-  #nativeCheckInputs = [ gtest ];
-
   cmakeFlags = [
     "-DDEPENDENCY_CONFIG='../cmake-utils/DependenciesFromLocalSystem.cmake'"
     "-DCRYFS_UPDATE_CHECKS:BOOL=FALSE"
     "-DBoost_USE_STATIC_LIBS:BOOL=FALSE" # this option is case sensitive
     "-DBUILD_TESTING:BOOL=${if doCheck then "TRUE" else "FALSE"}"
-  ]; # ++ lib.optional doCheck "-DCMAKE_PREFIX_PATH=${gtest.dev}/lib/cmake";
+  ];
 
   # macFUSE needs to be installed for the test to succeed on Darwin
   doCheck = !stdenv.hostPlatform.isDarwin;
