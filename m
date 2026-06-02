From: "JeanCASPAR" <55629512+JeanCASPAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coq: refactor
Date: Tue, 02 Jun 2026 18:50:18 +0000
Message-ID: <527251.patch.0d88507c0b49@nixpkgs.nixlore.dev>
In-Reply-To: <527251@nixpkgs.nixlore.dev>
References: <527251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527251/commits/0d88507c0b495ebfe52a2338f1d5cdab18e5d889
X-GitHub-Login: JeanCASPAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coq needs findlib at runtime in order to load plugins:
https://rocq-prover.zulipchat.com/#narrow/channel/290990-Nix-and-Coq-Nix-Toolbox-devs-.26-users/topic/Add.20findlib.20as.20a.20propagatedBuildInput/with/596974707
---
 pkgs/applications/science/logic/coq/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
index ba2a85683764..069641b7cfe9 100644
--- a/pkgs/applications/science/logic/coq/default.nix
+++ b/pkgs/applications/science/logic/coq/default.nix
@@ -135,11 +135,12 @@ let
     ocamlPackages.findlib
   ]
   ++ lib.optional (coqAtLeast "8.14") dune;
-  ocamlPropagatedBuildInputs =
-    [ ]
-    ++ lib.optional (!coqAtLeast "8.10") ocamlPackages.camlp5
-    ++ lib.optional (!coqAtLeast "8.13") ocamlPackages.num
-    ++ lib.optional (coqAtLeast "8.13") ocamlPackages.zarith;
+  ocamlPropagatedBuildInputs = [
+    ocamlPackages.findlib
+  ]
+  ++ lib.optional (!coqAtLeast "8.10") ocamlPackages.camlp5
+  ++ lib.optional (!coqAtLeast "8.13") ocamlPackages.num
+  ++ lib.optional (coqAtLeast "8.13") ocamlPackages.zarith;
   self = stdenv.mkDerivation {
     pname = "coq";
     inherit (fetched) version src;
