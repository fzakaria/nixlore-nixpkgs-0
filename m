From: "Jonas Rembser" <jonas.rembser@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] root: 6.40.00 -> 6.40.04
Date: Thu, 27 Aug 2026 11:48:05 +0000
Message-ID: <557027.patch.20366e43df51@nixpkgs.nixlore.dev>
In-Reply-To: <557027@nixpkgs.nixlore.dev>
References: <557027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557027/commits/20366e43df511389182676700808a7c42c283849
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ROOT 6.40.04 contains many changes and bugfixes, so it's worth to
upgrade:

https://root.cern/doc/v640/release-notes.html#release-6.40.04
---
 pkgs/by-name/ro/root/clang-root.nix | 4 ++--
 pkgs/by-name/ro/root/package.nix    | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ro/root/clang-root.nix b/pkgs/by-name/ro/root/clang-root.nix
index c140a0332966..c44377c661e2 100644
--- a/pkgs/by-name/ro/root/clang-root.nix
+++ b/pkgs/by-name/ro/root/clang-root.nix
@@ -12,12 +12,12 @@
 
 stdenv.mkDerivation rec {
   pname = "clang-root";
-  version = "20-20260408-01";
+  version = "20-20260616-01";
 
   src = fetchgit {
     url = "https://github.com/root-project/llvm-project";
     tag = "ROOT-llvm${version}";
-    hash = "sha256-EXBUI1+DWkqTH4KdVoqxPjG8WyL0P5AEemLvBJqaVrQ=";
+    hash = "sha256-WRgM1vuK2vQ5CC/QkKnLtq6d61rfo1bCV9fIxPYWKiU=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
index 0d2aae4a19e1..e4f70c7761a7 100644
--- a/pkgs/by-name/ro/root/package.nix
+++ b/pkgs/by-name/ro/root/package.nix
@@ -56,7 +56,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "root";
-  version = "6.40.00";
+  version = "6.40.04";
 
   passthru = {
     tests = import ./tests { inherit callPackage; };
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://root.cern.ch/download/root_v${finalAttrs.version}.source.tar.gz";
-    hash = "sha256-Z2+P3okmzgWQK+f0TOfUkqSiBgAi/KsOPRxE9twPveg=";
+    hash = "sha256-9jHuvuPb6hKPFBX0t4T16DY3orQxGTvOdfEDhfce/FY=";
   };
 
   clad_src = fetchFromGitHub {
