From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnetcdf: 1.14.0 -> 1.14.1
Date: Sat, 04 Oct 2025 09:20:44 +0000
Message-ID: <448481.patch.9d1a76da63fb@nixpkgs.nixlore.dev>
In-Reply-To: <448481@nixpkgs.nixlore.dev>
References: <448481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448481/commits/9d1a76da63fbef84e48e3fc0aeb899209aeba1b8
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Parallel-NetCDF/PnetCDF/compare/checkpoint.1.14.0...checkpoint.1.14.1
---
 pkgs/by-name/pn/pnetcdf/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pn/pnetcdf/package.nix b/pkgs/by-name/pn/pnetcdf/package.nix
index fc75a96cab44..94011e5b4eb0 100644
--- a/pkgs/by-name/pn/pnetcdf/package.nix
+++ b/pkgs/by-name/pn/pnetcdf/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pnetcdf";
-  version = "1.14.0";
+  version = "1.14.1";
 
   src = fetchFromGitHub {
     owner = "Parallel-NetCDF";
     repo = "PnetCDF";
     tag = "checkpoint.${finalAttrs.version}";
-    hash = "sha256-Zyhzyvdh9Pf5GkcJW3duGgI6m3Dy0RR5B9YtA83Hpr4=";
+    hash = "sha256-nz40Ji9qh6UatlLOuChsWYvHwfVNacJI87usGBcYyFk=";
   };
 
   nativeBuildInputs = [
@@ -30,9 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ mpi ];
 
   postPatch = ''
-    patchShebangs src/binding/f77/buildiface
+    patchShebangs src/binding/f77/buildiface test examples benchmarks
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   doCheck = true;
 
   nativeCheckInputs = [ mpiCheckPhaseHook ];
