From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.pgsolver: 4.1 -> 4.4
Date: Fri, 07 Nov 2025 16:42:32 +0000
Message-ID: <459508.patch.f7aac81df788@nixpkgs.nixlore.dev>
In-Reply-To: <459508@nixpkgs.nixlore.dev>
References: <459508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459508/commits/f7aac81df788040bb9a10d6facc22bb3088c85c9
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/pgsolver/default.nix        | 41 ++++++++-----------
 1 file changed, 16 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/ocaml-modules/pgsolver/default.nix b/pkgs/development/ocaml-modules/pgsolver/default.nix
index a9880ce370ed..758ab03ae8db 100644
--- a/pkgs/development/ocaml-modules/pgsolver/default.nix
+++ b/pkgs/development/ocaml-modules/pgsolver/default.nix
@@ -1,45 +1,36 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
-  buildOasisPackage,
-  ounit,
-  tcs-lib,
+  buildDunePackage,
   extlib,
   ocaml-sat-solvers,
+  tcs-lib,
 }:
 
-buildOasisPackage rec {
+buildDunePackage (finalAttrs: {
   pname = "pgsolver";
-  version = "4.1";
+  version = "4.4";
 
   src = fetchFromGitHub {
     owner = "tcsprojects";
     repo = "pgsolver";
-    rev = "v${version}";
-    sha256 = "16skrn8qql9djpray25xv66rjgfl20js5wqnxyq1763nmyizyj8a";
-  };
-
-  # Compatibility with ocaml-sat-solvers 0.8
-  patches = fetchpatch {
-    url = "https://github.com/tcsprojects/pgsolver/commit/e57a4fc5c8050b8d4ada5583a6c65ecf8cd65141.patch";
-    hash = "sha256-QFKxWByptnCl1SfleNASyXmKM2gkh1OE66L8PAZX+TU=";
-    includes = [
-      "src/solvers/*.ml"
-      "src/tools/*.ml"
-    ];
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VQWXvZXfGHCfzz46aARyFXO/xlJ/7s39HFIfisEamXw=";
   };
 
-  # Compatibility with tcs-lib ≥ 0.6
-  postPatch = ''
-    substituteInPlace _oasis --replace-fail TCSLib tcs-lib
+  # upstream missing `public_names` within `executables` stanza
+  # adding this back to automatically install binaries
+  patchPhase = ''
+    runHook prePatch
+    sed -i '/^ (names /{ p; s/names/public_names/ }' src/apps/pgsolver/dune
+    sed -i '/^ (names /{ p; s/names/public_names/ }' src/apps/tools/dune
+    runHook postPatch
   '';
 
-  buildInputs = [ ounit ];
   propagatedBuildInputs = [
     extlib
-    tcs-lib
     ocaml-sat-solvers
+    tcs-lib
   ];
 
   meta = {
@@ -47,6 +38,6 @@ buildOasisPackage rec {
     homepage = "https://github.com/tcsprojects/pgsolver";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ mgttlinger ];
-    mainProgram = "pgsolver-bin";
+    mainProgram = "pgsolver";
   };
-}
+})
