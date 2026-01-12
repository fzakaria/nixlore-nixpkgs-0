From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmolcas: ensure gcc15 compatibility
Date: Mon, 12 Jan 2026 12:34:00 +0000
Message-ID: <479325.patch.91defc8d32dc@nixpkgs.nixlore.dev>
In-Reply-To: <479325@nixpkgs.nixlore.dev>
References: <479325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479325/commits/91defc8d32dcffdc5664bc2e039d6679497e44b7
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmolcas/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/openmolcas/package.nix b/pkgs/by-name/op/openmolcas/package.nix
index c3b43cf20f3e..3630ed9622b6 100644
--- a/pkgs/by-name/op/openmolcas/package.nix
+++ b/pkgs/by-name/op/openmolcas/package.nix
@@ -117,6 +117,9 @@ stdenv.mkDerivation rec {
 
   passthru = lib.optionalAttrs enableMpi { inherit mpi; };
 
+  # fix build with GCC 15
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   cmakeFlags = [
     "-DOPENMP=ON"
     "-DTOOLS=ON"
