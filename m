From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildDunePackage: enable __structuredAttrs
Date: Thu, 04 Jun 2026 06:02:33 +0000
Message-ID: <527856.patch.7415dc0d1a67@nixpkgs.nixlore.dev>
In-Reply-To: <527856@nixpkgs.nixlore.dev>
References: <527856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527856/commits/7415dc0d1a677732b740214a04fdd98d1d77edaf
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ripping off the bandaid. It shall be done!

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/build-support/ocaml/dune.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
index cbd1957dc2a8..0859be633d10 100644
--- a/pkgs/build-support/ocaml/dune.nix
+++ b/pkgs/build-support/ocaml/dune.nix
@@ -43,6 +43,7 @@ lib.extendMkDerivation {
         name = "ocaml${ocaml.version}-${pname}-${version}";
 
         strictDeps = true;
+        __structuredAttrs = true;
 
         inherit enableParallelBuilding;
         dontAddStaticConfigureFlags = true;
