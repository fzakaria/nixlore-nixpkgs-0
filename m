From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/27] ocamlPackages.ocaml-solo5.tests: keep a single output
Date: Sun, 27 Sep 2026 09:38:20 +0000
Message-ID: <567406.patch.65efe34ac64c@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/65efe34ac64c46a4795db468d6b193e1739c5f32
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The custom installPhase installs everything into $out, so keep a single
output when buildDunePackage starts splitting outputs by default.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
---
 pkgs/development/ocaml-modules/ocaml-solo5/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ocaml-solo5/default.nix b/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
index 51e330cd4141..49dc971f3246 100644
--- a/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
@@ -112,6 +112,9 @@ stdenv.mkDerivation (finalAttrs: {
 
               env.MODE = mode;
 
+              # The custom installPhase installs everything into $out.
+              outputs = [ "out" ];
+
               buildPhase = ''
                 runHook preBuild
                 dune build @default
