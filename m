From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/27] ocamlPackages.sail: keep a single output
Date: Sun, 27 Sep 2026 09:38:19 +0000
Message-ID: <567406.patch.8d741da18fb9@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/8d741da18fb92eaa56b09551bcb72bb94e86a139
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sail loads its dune-site plugins, and the libraries they link against,
through findlib at runtime, so the library can't be split into a
separate dev output without creating a reference cycle.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
---
 pkgs/development/ocaml-modules/sail/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ocaml-modules/sail/default.nix b/pkgs/development/ocaml-modules/sail/default.nix
index 5a11bdfa8bb2..72c76e3e7ca7 100644
--- a/pkgs/development/ocaml-modules/sail/default.nix
+++ b/pkgs/development/ocaml-modules/sail/default.nix
@@ -74,6 +74,10 @@ buildDunePackage {
     dune runtest ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
     runHook postCheck
   '';
+  # sail loads its dune-site plugins, and the libraries they link against,
+  # through findlib at runtime, so the library can't be split into a
+  # separate "dev" output.
+  outputs = [ "out" ];
   installPhase = ''
     runHook preInstall
     dune install --prefix $out --libdir $OCAMLFIND_DESTDIR
