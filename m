From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bpf-linker: 0.9.14 -> 0.9.15
Date: Tue, 26 Aug 2025 15:40:51 +0000
Message-ID: <437159.patch.d85913e9f927@nixpkgs.nixlore.dev>
In-Reply-To: <437159@nixpkgs.nixlore.dev>
References: <437159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437159/commits/d85913e9f92737a3b5ac43c6f6fdd739132b4b2d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpf-linker/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bp/bpf-linker/package.nix b/pkgs/by-name/bp/bpf-linker/package.nix
index 6dbafda7f2fa..d1e13578a833 100644
--- a/pkgs/by-name/bp/bpf-linker/package.nix
+++ b/pkgs/by-name/bp/bpf-linker/package.nix
@@ -3,31 +3,31 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
-  llvmPackages_20,
+  rustc,
   zlib,
-  ncurses,
   libxml2,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "bpf-linker";
-  version = "0.9.14";
+  version = "0.9.15";
 
   src = fetchFromGitHub {
     owner = "aya-rs";
     repo = "bpf-linker";
     tag = "v${version}";
-    hash = "sha256-accW1w0Mn9Mo9r2LrupQdgx+3850Dth8EfnnuzO+ZzM=";
+    hash = "sha256-5HXYtAn6KaFXsiA3Nt0IwmFLOXBhZWYrD8cMZ8rZ1fk=";
   };
 
-  cargoHash = "sha256-D1N4zQjpllQg6Nn92+HWWsSmGsOon0mygErWg3X8Gx8=";
+  cargoHash = "sha256-coIcd6WjVQM/b51jwkG8It/wubXx6wuuPlzzelPFE38=";
 
   buildNoDefaultFeatures = true;
+  buildFeatures = [ "llvm-${lib.versions.major rustc.llvm.version}" ];
+
+  nativeBuildInputs = [ rustc.llvm ];
 
-  nativeBuildInputs = [ llvmPackages_20.llvm ];
   buildInputs = [
     zlib
-    ncurses
     libxml2
   ];
 
