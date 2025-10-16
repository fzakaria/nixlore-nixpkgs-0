From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.evosax: skip failing tests
Date: Thu, 16 Oct 2025 12:02:26 +0000
Message-ID: <452567.patch.e7ef949c7df0@nixpkgs.nixlore.dev>
In-Reply-To: <452567@nixpkgs.nixlore.dev>
References: <452567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452567/commits/e7ef949c7df00015c471dc27e90630dbfe94ce9a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/evosax/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/evosax/default.nix b/pkgs/development/python-modules/evosax/default.nix
index c11d37113080..e0de3f633427 100644
--- a/pkgs/development/python-modules/evosax/default.nix
+++ b/pkgs/development/python-modules/evosax/default.nix
@@ -7,14 +7,11 @@
   setuptools,
 
   # dependencies
-  chex,
   dotmap,
   flax,
   jax,
-  jaxlib,
   matplotlib,
   numpy,
-  pyyaml,
 
   # tests
   # brax, (unpackaged)
@@ -62,6 +59,11 @@ buildPythonPackage rec {
     # Requires unpackaged gymnax
     "test_env_ffw_rollout"
 
+    # TypeError: ShapedArray.__init__() got an unexpected keyword argument 'named_shape'
+    "test_base_api"
+    "test_run"
+    "test_run_scan"
+
     # Tries to download a data set from the internet
     "test_brax_problem_eval"
     "test_brax_problem_init"
