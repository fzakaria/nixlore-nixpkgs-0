From: "Liam Murphy" <liampm32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bender: 0.28.2 -> 0.31.0
Date: Thu, 18 Jun 2026 10:07:47 +0000
Message-ID: <532944.patch.2ffbde2794b4@nixpkgs.nixlore.dev>
In-Reply-To: <532944@nixpkgs.nixlore.dev>
References: <532944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532944/commits/2ffbde2794b411b3952bc064a24a8321edacff8d
X-GitHub-Login: Smephite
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
