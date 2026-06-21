From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.buildDunePackage: enable structured attrs and disable dune cache
Date: Sun, 21 Jun 2026 21:54:04 +0000
Message-ID: <534051.patch.1406fe92840c@nixpkgs.nixlore.dev>
In-Reply-To: <534051@nixpkgs.nixlore.dev>
References: <534051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534051/commits/1406fe92840c74fb52aa6b6b6956d44a0991b76c
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/ocaml/dune.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
index cbd1957dc2a8..8e73c4f4e2b6 100644
--- a/pkgs/build-support/ocaml/dune.nix
+++ b/pkgs/build-support/ocaml/dune.nix
@@ -42,8 +42,12 @@ lib.extendMkDerivation {
       {
         name = "ocaml${ocaml.version}-${pname}-${version}";
 
+        __structuredAttrs = true;
+
         strictDeps = true;
 
+        env.DUNE_CACHE = "disabled";
+
         inherit enableParallelBuilding;
         dontAddStaticConfigureFlags = true;
         configurePlatforms = [ ];
