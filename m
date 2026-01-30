From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.cvxopt: include SuiteSparse build dependencies
Date: Fri, 30 Jan 2026 01:42:39 +0000
Message-ID: <485208.patch.f92ad6cb353e@nixpkgs.nixlore.dev>
In-Reply-To: <485208@nixpkgs.nixlore.dev>
References: <485208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485208/commits/f92ad6cb353e8241b0fe1cef0b83a23ef0c4c7e5
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CVXOPT_SUITESPARSE_* variables only pass SuiteSparse's include and
library directories to setup.py, so SuiteSparse's propagated inputs
never reach the build. Add suitesparse to buildInputs so that, with
CUDA, cholmod.h finds cublas_v2.h and the CUDA runtime headers.

Assisted-by: Codex (GPT-6)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/cvxopt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/cvxopt/default.nix b/pkgs/development/python-modules/cvxopt/default.nix
index 19d629fe3c36..fe3f40b1c841 100644
--- a/pkgs/development/python-modules/cvxopt/default.nix
+++ b/pkgs/development/python-modules/cvxopt/default.nix
@@ -34,6 +34,7 @@ buildPythonPackage (finalAttrs: {
   buildInputs = [
     blas
     lapack
+    suitesparse
   ];
 
   build-system = [
