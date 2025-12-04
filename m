From: "redianthus" <l@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmp
Date: Thu, 04 Dec 2025 18:21:31 +0000
Message-ID: <467888.patch.59123f0ca007@nixpkgs.nixlore.dev>
In-Reply-To: <467888@nixpkgs.nixlore.dev>
References: <467888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467888/commits/59123f0ca007ef6eb1cab2a485ed10ea6394338f
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/goblint-cil/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/ocaml-modules/goblint-cil/default.nix b/pkgs/development/ocaml-modules/goblint-cil/default.nix
index 311095c3497b..3471b8875d22 100644
--- a/pkgs/development/ocaml-modules/goblint-cil/default.nix
+++ b/pkgs/development/ocaml-modules/goblint-cil/default.nix
@@ -36,6 +36,12 @@ buildDunePackage (finalAttrs: {
     zarith
   ];
 
+  postInstall = ''
+    substituteInPlace "$out/bin/cilly" --replace-fail \
+       '$FindBin::RealBin/../lib/perl5'
+      "'$out'/lib/ocaml/5.3.0/site-lib/perl5"
+  '';
+
   meta = {
     description = "A front-end for the C programming language that facilitates program analysis and transformation";
     homepage = "https://github.com/goblint/cil";
