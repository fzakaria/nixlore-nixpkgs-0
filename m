From: "JeanCASPAR" <55629512+JeanCASPAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocq-core: refactor
Date: Tue, 02 Jun 2026 18:50:17 +0000
Message-ID: <527251.patch.329ddfdb62bf@nixpkgs.nixlore.dev>
In-Reply-To: <527251@nixpkgs.nixlore.dev>
References: <527251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527251/commits/329ddfdb62bf07a3186775c737376b13fd508d22
X-GitHub-Login: JeanCASPAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rocq needs findlib at runtime in order to load plugins:
https://rocq-prover.zulipchat.com/#narrow/channel/290990-Nix-and-Coq-Nix-Toolbox-devs-.26-users/topic/Add.20findlib.20as.20a.20propagatedBuildInput/with/596974707
---
 pkgs/applications/science/logic/rocq-core/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/rocq-core/default.nix b/pkgs/applications/science/logic/rocq-core/default.nix
index 6f1c384d005f..1463c420cfcd 100644
--- a/pkgs/applications/science/logic/rocq-core/default.nix
+++ b/pkgs/applications/science/logic/rocq-core/default.nix
@@ -72,7 +72,10 @@ let
     ocamlPackages.findlib
     dune
   ];
-  ocamlPropagatedBuildInputs = [ ocamlPackages.zarith ];
+  ocamlPropagatedBuildInputs = [
+    ocamlPackages.findlib
+    ocamlPackages.zarith
+  ];
   self = stdenv.mkDerivation {
     pname = "rocq";
     inherit (fetched) version src;
