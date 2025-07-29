From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.numpyro: skip newly failing tests
Date: Tue, 29 Jul 2025 21:06:57 +0000
Message-ID: <429462.patch.87553253bf9c@nixpkgs.nixlore.dev>
In-Reply-To: <429462@nixpkgs.nixlore.dev>
References: <429462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429462/commits/87553253bf9c29b0cfd5f6a6a4721d8d32d915f6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pyro-ppl/numpyro/issues/2055
---
 pkgs/development/python-modules/numpyro/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
index 5546586b7d07..da26a2cb9c49 100644
--- a/pkgs/development/python-modules/numpyro/default.nix
+++ b/pkgs/development/python-modules/numpyro/default.nix
@@ -92,6 +92,11 @@ buildPythonPackage rec {
 
     # ValueError: compiling computation that requires 2 logical devices, but only 1 XLA devices are available (num_replicas=2)
     "test_chain"
+
+    # Failing since flax==0.11.0
+    # KeyError: "No RngStream named 'dropout' found in Rngs."
+    # https://github.com/pyro-ppl/numpyro/issues/2055
+    "test_nnx_state_dropout_smoke"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # AssertionError: Not equal to tolerance rtol=0.06, atol=0
