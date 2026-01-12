From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwchem: ensure gcc15 compatibility
Date: Mon, 12 Jan 2026 13:58:37 +0000
Message-ID: <479352.patch.24cbf25d5fe2@nixpkgs.nixlore.dev>
In-Reply-To: <479352@nixpkgs.nixlore.dev>
References: <479352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479352/commits/24cbf25d5fe2e381130b4e1f5408500ed6759f1e
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/chemistry/nwchem/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/chemistry/nwchem/default.nix b/pkgs/applications/science/chemistry/nwchem/default.nix
index 910c3f19acec..9b082276f676 100644
--- a/pkgs/applications/science/chemistry/nwchem/default.nix
+++ b/pkgs/applications/science/chemistry/nwchem/default.nix
@@ -158,7 +158,7 @@ stdenv.mkDerivation rec {
   '';
 
   # Required for build with gcc-14
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-int";
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-int -std=gnu17";
 
   enableParallelBuilding = true;
 
