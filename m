From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.numpyro: 0.18.0 -> 0.19.0
Date: Tue, 05 Aug 2025 10:37:27 +0000
Message-ID: <431134.patch.7455df3c51e0@nixpkgs.nixlore.dev>
In-Reply-To: <431134@nixpkgs.nixlore.dev>
References: <431134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431134/commits/7455df3c51e07a99474c6751a4433c0a5046110b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyro-ppl/numpyro/compare/refs/tags/0.18.0...refs/tags/0.19.0

Changelog: https://github.com/pyro-ppl/numpyro/releases/tag/0.19.0
---
 pkgs/development/python-modules/numpyro/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
index da26a2cb9c49..58d5604d0005 100644
--- a/pkgs/development/python-modules/numpyro/default.nix
+++ b/pkgs/development/python-modules/numpyro/default.nix
@@ -16,6 +16,7 @@
 
   # tests
   dm-haiku,
+  equinox,
   flax,
   funsor,
   graphviz,
@@ -29,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "numpyro";
-  version = "0.18.0";
+  version = "0.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyro-ppl";
     repo = "numpyro";
     tag = version;
-    hash = "sha256-0X/ta2yfzjf3JnZYdUAzQmXvbsDpwFCJe/bArMSWQgU=";
+    hash = "sha256-3kzaINsz1Mjk97ERQsQIYIBz7CVmXtVDn0edJFMHQWs=";
   };
 
   build-system = [ setuptools ];
@@ -51,6 +52,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     dm-haiku
+    equinox
     flax
     funsor
     graphviz
@@ -92,11 +94,6 @@ buildPythonPackage rec {
 
     # ValueError: compiling computation that requires 2 logical devices, but only 1 XLA devices are available (num_replicas=2)
     "test_chain"
-
-    # Failing since flax==0.11.0
-    # KeyError: "No RngStream named 'dropout' found in Rngs."
-    # https://github.com/pyro-ppl/numpyro/issues/2055
-    "test_nnx_state_dropout_smoke"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # AssertionError: Not equal to tolerance rtol=0.06, atol=0
