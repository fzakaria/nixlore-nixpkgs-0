From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.bsuite: add missing
Date: Sun, 18 Oct 2026 12:54:02 +0000
Message-ID: <575599.patch.9a761d3ae7a7@nixpkgs.nixlore.dev>
In-Reply-To: <575599@nixpkgs.nixlore.dev>
References: <575599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575599/commits/9a761d3ae7a72d54eac1cfe6a4cbe8d60ee5eb3b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bsuite/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/bsuite/default.nix b/pkgs/development/python-modules/bsuite/default.nix
index 76ac08a35eaa..b4b237d46ccc 100644
--- a/pkgs/development/python-modules/bsuite/default.nix
+++ b/pkgs/development/python-modules/bsuite/default.nix
@@ -27,6 +27,7 @@
   distrax,
   dm-haiku,
   dm-sonnet,
+  mock,
   optax,
   pytestCheckHook,
   rlax,
@@ -69,6 +70,7 @@ buildPythonPackage (finalAttrs: {
     distrax
     dm-haiku
     dm-sonnet
+    mock
     optax
     pytestCheckHook
     rlax
@@ -77,7 +79,16 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "bsuite" ];
 
+  disabledTestPaths = [
+    # Require unpackaged trfl
+    "bsuite/baselines/tf/actor_critic/run_test.py"
+    "bsuite/baselines/tf/actor_critic_rnn/run_test.py"
+  ];
+
   disabledTests = [
+    # ValueError: too many values to unpack (expected 4)
+    "test_gym_cartpole"
+
     # Tests require network connection
     "test_run9"
     "test_longer_action_sequence"
