From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/27] ocamlPackages.ounit: don't inherit outputsToInstall from ounit2
Date: Sun, 27 Sep 2026 09:38:10 +0000
Message-ID: <567406.patch.645d14aad673@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/645d14aad67396f06027813c7491aa5307615a75
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.outputsToInstall of ounit2 refers to its own outputs, which this
package doesn't necessarily have.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
---
 pkgs/development/ocaml-modules/ounit/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ounit/default.nix b/pkgs/development/ocaml-modules/ounit/default.nix
index 6f355769c6d0..c03c1673a652 100644
--- a/pkgs/development/ocaml-modules/ounit/default.nix
+++ b/pkgs/development/ocaml-modules/ounit/default.nix
@@ -7,7 +7,9 @@
 
 stdenv.mkDerivation {
   pname = "ocaml${ocaml.version}-ounit";
-  inherit (ounit2) version src meta;
+  inherit (ounit2) version src;
+  # ounit2 has other outputs than this package.
+  meta = removeAttrs ounit2.meta [ "outputsToInstall" ];
 
   nativeBuildInputs = [ findlib ];
   propagatedBuildInputs = [ ounit2 ];
