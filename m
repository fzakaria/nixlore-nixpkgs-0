From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ocamlPackages.frama-c-lannotate: 0.2.5 -> 0.2.6
Date: Tue, 28 Jul 2026 16:35:56 +0000
Message-ID: <546747.patch.48081132f50b@nixpkgs.nixlore.dev>
In-Reply-To: <546747@nixpkgs.nixlore.dev>
References: <546747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546747/commits/48081132f50bb8948ab4fa25663fa5469cf9a6e1
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/frama-c-lannotate/default.nix    | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/frama-c-lannotate/default.nix b/pkgs/development/ocaml-modules/frama-c-lannotate/default.nix
index c6401c1d1a1d..9bad21fd2118 100644
--- a/pkgs/development/ocaml-modules/frama-c-lannotate/default.nix
+++ b/pkgs/development/ocaml-modules/frama-c-lannotate/default.nix
@@ -2,17 +2,21 @@
   lib,
   buildDunePackage,
   dune-site,
-  fetchzip,
+  fetchFromGitLab,
   frama-c,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "frama-c-lannotate";
-  version = "0.2.5";
+  version = "0.2.6";
 
-  src = fetchzip {
-    url = "https://git.frama-c.com/pub/ltest/lannotate/-/archive/${finalAttrs.version}/lannotate-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-S7/So+1HBdkeq4k7BisEe2gpzW4vHFi6x8J8evaPgRw=";
+  src = fetchFromGitLab {
+    domain = "git.frama-c.com";
+    group = "pub";
+    owner = "ltest";
+    repo = "lannotate";
+    rev = finalAttrs.version;
+    hash = "sha256-F08YrRtRdRZXNfGqdIc0ATOfWN8Kw0RXYY579da9Xuw=";
   };
 
   propagatedBuildInputs = [
