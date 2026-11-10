From: "remix7531" <131352678+remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocq-core: propagate findlib
Date: Tue, 10 Nov 2026 17:24:45 +0000
Message-ID: <586268.patch.be912049d57e@nixpkgs.nixlore.dev>
In-Reply-To: <586268@nixpkgs.nixlore.dev>
References: <586268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586268/commits/be912049d57edb1c629b8a995c19145cc1b5980b
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Propagate findlib so its setup hook populates OCAMLPATH in downstream environments. This lets Rocq discover plugins such as coq-bignums.plugin when bignums is pulled in through coqprime.
---
 pkgs/applications/science/logic/rocq-core/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/rocq-core/default.nix b/pkgs/applications/science/logic/rocq-core/default.nix
index 01d2a7385b1d..10c42a1324ec 100644
--- a/pkgs/applications/science/logic/rocq-core/default.nix
+++ b/pkgs/applications/science/logic/rocq-core/default.nix
@@ -73,10 +73,10 @@ let
     ocamlPackages.findlib
     dune
   ];
-  ocamlBuildInputs = [
+  ocamlPropagatedBuildInputs = [
     ocamlPackages.findlib
+    ocamlPackages.zarith
   ];
-  ocamlPropagatedBuildInputs = [ ocamlPackages.zarith ];
   self = stdenv.mkDerivation {
     pname = "rocq";
     inherit (fetched) version src;
@@ -134,7 +134,7 @@ let
     };
 
     nativeBuildInputs = [ pkg-config ] ++ ocamlNativeBuildInputs;
-    buildInputs = [ ncurses ] ++ ocamlBuildInputs;
+    buildInputs = [ ncurses ];
 
     propagatedBuildInputs = ocamlPropagatedBuildInputs;
 
