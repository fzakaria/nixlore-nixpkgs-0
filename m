From: "remix7531" <131352678+remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocq-core: propagate findlib
Date: Tue, 10 Nov 2026 17:24:45 +0000
Message-ID: <586268.patch.94878b6df070@nixpkgs.nixlore.dev>
In-Reply-To: <586268@nixpkgs.nixlore.dev>
References: <586268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586268/commits/94878b6df070b7efdda7951315a449ce1e0805c7
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Propagate findlib so its setup hook populates OCAMLPATH in downstream environments. This lets Rocq discover plugins such as coq-bignums.plugin when bignums is pulled in through coqprime.
---
 pkgs/applications/science/logic/rocq-core/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/rocq-core/default.nix b/pkgs/applications/science/logic/rocq-core/default.nix
index 01d2a7385b1d..804cb64dddf3 100644
--- a/pkgs/applications/science/logic/rocq-core/default.nix
+++ b/pkgs/applications/science/logic/rocq-core/default.nix
@@ -76,7 +76,10 @@ let
   ocamlBuildInputs = [
     ocamlPackages.findlib
   ];
-  ocamlPropagatedBuildInputs = [ ocamlPackages.zarith ];
+  ocamlPropagatedBuildInputs = [
+    ocamlPackages.findlib
+    ocamlPackages.zarith
+  ];
   self = stdenv.mkDerivation {
     pname = "rocq";
     inherit (fetched) version src;
