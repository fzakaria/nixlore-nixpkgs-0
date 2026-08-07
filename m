From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.eio: disable tests with OCaml < 5.1
Date: Fri, 07 Aug 2026 12:11:07 +0000
Message-ID: <550157.patch.130b523c34f4@nixpkgs.nixlore.dev>
In-Reply-To: <550157@nixpkgs.nixlore.dev>
References: <550157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550157/commits/130b523c34f45df258f856f19c1084fce3bf3061
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/eio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/eio/default.nix b/pkgs/development/ocaml-modules/eio/default.nix
index c54dfe309598..eedb17e5223a 100644
--- a/pkgs/development/ocaml-modules/eio/default.nix
+++ b/pkgs/development/ocaml-modules/eio/default.nix
@@ -77,7 +77,7 @@ buildDunePackage (finalAttrs: {
     mdx.bin
   ];
 
-  doCheck = true;
+  doCheck = lib.versionAtLeast ocaml.version "5.1";
 
   meta = {
     homepage = "https://github.com/ocaml-multicore/eio";
