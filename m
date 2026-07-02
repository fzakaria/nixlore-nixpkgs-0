From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocq-core: update repo, build coqide-server
Date: Thu, 02 Jul 2026 21:02:13 +0000
Message-ID: <537939.patch.9a45892a98f8@nixpkgs.nixlore.dev>
In-Reply-To: <537939@nixpkgs.nixlore.dev>
References: <537939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537939/commits/9a45892a98f8c6d9baf08c5d02d454ae5c4ad1af
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/rocq-core/default.nix       | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/science/logic/rocq-core/default.nix b/pkgs/applications/science/logic/rocq-core/default.nix
index 6f1c384d005f..ab0e27eba9a0 100644
--- a/pkgs/applications/science/logic/rocq-core/default.nix
+++ b/pkgs/applications/science/logic/rocq-core/default.nix
@@ -44,8 +44,8 @@ let
       {
         inherit release releaseRev;
         location = {
-          owner = "coq";
-          repo = "coq";
+          owner = "rocq-prover";
+          repo = "rocq";
         };
       }
       args.version;
@@ -130,7 +130,11 @@ let
     };
 
     nativeBuildInputs = [ pkg-config ] ++ ocamlNativeBuildInputs;
-    buildInputs = [ ncurses ];
+    buildInputs = [
+      ncurses
+      ocamlPackages.camlzip
+      ocamlPackages.yojson
+    ];
 
     propagatedBuildInputs = ocamlPropagatedBuildInputs;
 
@@ -157,22 +161,18 @@ let
 
     prefixKey = "-prefix ";
 
+    buildFlags = [ "world" ];
+
     enableParallelBuilding = true;
 
     createFindlibDestdir = true;
 
-    buildPhase = ''
-      runHook preBuild
-      make dunestrap
-      dune build -p rocq-runtime,rocq-core -j $NIX_BUILD_CORES
-      runHook postBuild
-    '';
-
     installPhase = ''
       runHook preInstall
-      dune install --prefix $out rocq-runtime rocq-core
+      dune install --prefix $out rocq-runtime rocq-core coqide-server
       ln -s $out/lib/rocq-runtime $OCAMLFIND_DESTDIR/rocq-runtime
       ln -s $out/lib/rocq-core $OCAMLFIND_DESTDIR/rocq-core
+      ln -s $out/lib/coqide-server $OCAMLFIND_DESTDIR/coqide-server
       runHook postInstall
     '';
 
