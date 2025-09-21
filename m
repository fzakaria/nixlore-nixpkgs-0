From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.equinox: disable speed tests
Date: Sun, 21 Sep 2025 09:18:12 +0000
Message-ID: <444916.patch.9e48a4b1761e@nixpkgs.nixlore.dev>
In-Reply-To: <444916@nixpkgs.nixlore.dev>
References: <444916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444916/commits/9e48a4b1761edc5722d8e79b19f3b9c945b9ac12
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/equinox/default.nix           | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/equinox/default.nix b/pkgs/development/python-modules/equinox/default.nix
index b56147a10b5b..afb839592c5f 100644
--- a/pkgs/development/python-modules/equinox/default.nix
+++ b/pkgs/development/python-modules/equinox/default.nix
@@ -52,14 +52,6 @@ buildPythonPackage rec {
     })
   ];
 
-  # Relax speed constraints on tests that can fail on busy builders
-  postPatch = ''
-    substituteInPlace tests/test_while_loop.py \
-      --replace-fail "speed < 0.1" "speed < 0.5" \
-      --replace-fail "speed < 0.5" "speed < 1" \
-      --replace-fail "speed < 1" "speed < 20"
-  '';
-
   build-system = [ hatchling ];
 
   dependencies = [
@@ -76,7 +68,13 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+  disabledTests = [
+    # These depend on system load and keep failing on Hydra.
+    "test_speed_while"
+    "test_speed_buffer_while"
+    "test_speed_grad_checkpointed_while"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # SystemError: nanobind::detail::nb_func_error_except(): exception could not be translated!
     "test_filter"
   ];
