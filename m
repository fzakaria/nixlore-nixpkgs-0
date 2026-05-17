From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-heuristic-gc: 0.7.3 -> 0.7.4
Date: Sun, 17 May 2026 12:32:00 +0000
Message-ID: <521239.patch.1109df3cdf29@nixpkgs.nixlore.dev>
In-Reply-To: <521239@nixpkgs.nixlore.dev>
References: <521239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521239/commits/1109df3cdf296926c31b1e199a6a296cd433901b
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-heuristic-gc/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/nix-heuristic-gc/package.nix b/pkgs/by-name/ni/nix-heuristic-gc/package.nix
index eccd9bd55aef..77e7aecbadb6 100644
--- a/pkgs/by-name/ni/nix-heuristic-gc/package.nix
+++ b/pkgs/by-name/ni/nix-heuristic-gc/package.nix
@@ -4,31 +4,35 @@
   lib,
   fetchFromGitHub,
   nixVersions,
+  pkg-config,
   boost,
   python3Packages,
 }:
 python3Packages.buildPythonPackage rec {
   pname = "nix-heuristic-gc";
-  version = "0.7.3";
+  version = "0.7.4";
   format = "setuptools";
   src = fetchFromGitHub {
     owner = "risicle";
     repo = "nix-heuristic-gc";
     tag = "v${version}";
-    hash = "sha256-aTwILsqqlV0DEm9AhDKd6HCB022BbebPH/VwzDgzS4E=";
+    hash = "sha256-T/PKn005gkALJP2FfHfWJj5UIRP9IYkvMOT3+kMY3Wo=";
   };
 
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
+  nativeBuildInputs = [
+    pkg-config
+  ];
   propagatedBuildInputs = [
     python3Packages.humanfriendly
     python3Packages.rustworkx
