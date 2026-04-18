From: "Liam Murphy" <liampm32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bender: 0.28.2 -> 0.31.0
Date: Sat, 18 Apr 2026 23:29:44 +0000
Message-ID: <511264.patch.391192e9ab86@nixpkgs.nixlore.dev>
In-Reply-To: <511264@nixpkgs.nixlore.dev>
References: <511264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511264/commits/391192e9ab86f00a4e6cce3760e49ed3fed0e806
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bender/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/be/bender/package.nix b/pkgs/by-name/be/bender/package.nix
index 62f82048b15d..d24cf42cfeeb 100644
--- a/pkgs/by-name/be/bender/package.nix
+++ b/pkgs/by-name/be/bender/package.nix
@@ -10,21 +10,21 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bender";
-  version = "0.28.2";
+  version = "0.31.0";
 
   src = fetchFromGitHub {
     owner = "pulp-platform";
     repo = "bender";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OJWYhs5QmfUC1I5OkEJAeLTpklEQyQ6024wmhv1sSnA=";
+    hash = "sha256-91VS3cXscq2Lu2oP3b5WJ1sp7HhMhw+BgOVTFsC6pnc=";
   };
 
-  cargoHash = "sha256-nZ2gchifWSmDlVJIsPcvrnUxzhyXYoA1kE9f2pZDJzs=";
+  cargoHash = "sha256-lgEg9Sf5n3zbm/vbn+vLBGmqBOA1aTcCBCFYrzwPVCk=";
 
   nativeCheckInputs = [ gitMinimal ];
   postCheck = ''
     patchShebangs --build tests
-    BENDER="target/${target}/$cargoBuildType/bender" tests/run_all.sh
+    BENDER="$PWD/target/${target}/$cargoBuildType/bender" tests/run_all.sh
   '';
 
   meta = {
