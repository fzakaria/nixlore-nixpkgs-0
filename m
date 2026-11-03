From: "remix7531" <131352678+remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.bignums: propagate findlib
Date: Tue, 03 Nov 2026 21:21:30 +0000
Message-ID: <582830.patch.2c0a65f26074@nixpkgs.nixlore.dev>
In-Reply-To: <582830@nixpkgs.nixlore.dev>
References: <582830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582830/commits/2c0a65f26074a08fe4a774e50ddd35c723bc4ea9
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bignums ships an OCaml plugin, coq-bignums.plugin, which Rocq finds
through OCAMLPATH. Only the findlib setup hook fills OCAMLPATH, and
nothing propagated findlib, so any environment that pulled in bignums
through a dependency, such as a mkShell with coqprime, failed with
"Findlib error: coq-bignums.plugin not found".

Propagate findlib, as coq-elpi, QuickChick and coq-hammer already do for
their plugins.
---
 pkgs/development/rocq-modules/bignums/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/bignums/default.nix b/pkgs/development/rocq-modules/bignums/default.nix
index a2b5d9783649..c816924a15e7 100644
--- a/pkgs/development/rocq-modules/bignums/default.nix
+++ b/pkgs/development/rocq-modules/bignums/default.nix
@@ -50,7 +50,10 @@ mkRocqDerivation {
 
   mlPlugin = true;
 
-  propagatedBuildInputs = [ stdlib ];
+  propagatedBuildInputs = [
+    stdlib
+    rocq-core.ocamlPackages.findlib
+  ];
 
   useCoqifVersion = v: v != null && v != "dev" && lib.versions.isLt "9.0.0+rocq" v;
 
