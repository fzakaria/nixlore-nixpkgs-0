From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] plumed: cleanup
Date: Tue, 29 Sep 2026 11:32:04 +0000
Message-ID: <568228.patch.4f7be3c0a7c2@nixpkgs.nixlore.dev>
In-Reply-To: <568228@nixpkgs.nixlore.dev>
References: <568228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568228/commits/4f7be3c0a7c2a3b5598f35b69351bfd1a7876d3d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plumed/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/pl/plumed/package.nix b/pkgs/by-name/pl/plumed/package.nix
index e0ea4f987d02..e7ef4568927c 100644
--- a/pkgs/by-name/pl/plumed/package.nix
+++ b/pkgs/by-name/pl/plumed/package.nix
@@ -3,6 +3,9 @@
   lib,
   fetchFromGitHub,
   blas,
+
+  # passthru
+  nix-update-script,
 }:
 
 assert !blas.isILP64;
@@ -11,6 +14,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "plumed";
   version = "2.10.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "plumed";
     repo = "plumed2";
@@ -26,10 +32,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Molecular metadynamics library";
     homepage = "https://github.com/plumed/plumed2";
     license = lib.licenses.lgpl3Only;
     maintainers = [ lib.maintainers.sheepforce ];
+    mainProgram = "plumed";
   };
 })
