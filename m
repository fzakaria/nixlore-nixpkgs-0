From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildDunePackage: use final version in name
Date: Mon, 10 Aug 2026 22:13:50 +0000
Message-ID: <551293.patch.53a14cec89d4@nixpkgs.nixlore.dev>
In-Reply-To: <551293@nixpkgs.nixlore.dev>
References: <551293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551293/commits/53a14cec89d4e5ed9a1ec07c424e74abf4b35bbf
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/ocaml/dune.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
index cbd1957dc2a8..c97127bc4083 100644
--- a/pkgs/build-support/ocaml/dune.nix
+++ b/pkgs/build-support/ocaml/dune.nix
@@ -40,7 +40,7 @@ lib.extendMkDerivation {
       throw "${pname}-${version} is not available for OCaml ${ocaml.version}"
     else
       {
-        name = "ocaml${ocaml.version}-${pname}-${version}";
+        name = "ocaml${ocaml.version}-${pname}-${finalAttrs.version}";
 
         strictDeps = true;
 
