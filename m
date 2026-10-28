From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python3Packages.angr: preserve and relax the z3-solver dependency
Date: Wed, 28 Oct 2026 08:09:13 +0000
Message-ID: <579961.patch.48070f0c1373@nixpkgs.nixlore.dev>
In-Reply-To: <579961@nixpkgs.nixlore.dev>
References: <579961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579961/commits/48070f0c13733233fbb66177d6ce776cffc564d0
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep the upstream runtime requirement and relax its exact version pin to use Z3 5.3.1.
Remove Z3 from build-system.requires, since Nix supplies it and pythonRelaxDeps only changes runtime metadata.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/python-modules/angr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
index c542073942ae..f97ea574d5f1 100644
--- a/pkgs/development/python-modules/angr/default.nix
+++ b/pkgs/development/python-modules/angr/default.nix
@@ -68,12 +68,12 @@ buildPythonPackage (finalAttrs: {
   pythonRelaxDeps = [
     "cxxheaderparser"
     "lmdb"
+    "z3-solver"
   ];
 
-  # z3 does not provide a dist-info, so python-runtime-deps-check will fail
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '"z3-solver==5.1.0.0",' ""
+    # Nix supplies the build dependency; keep the runtime requirement.
+    sed -i '/^\[build-system\]/,/^\[/{ /"z3-solver/d; }' pyproject.toml
 
     # cxxheaderparser 1.x represents member-function pointers using Pointer.
     substituteInPlace angr/sim_type.py \
