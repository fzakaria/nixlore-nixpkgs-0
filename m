From: =?utf-8?q?S=C3=A9bastien_Maret?= <sebastien.maret@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spectral-cube: fix build
Date: Mon, 05 Oct 2026 12:42:33 +0000
Message-ID: <570502.patch.6c697a712dfb@nixpkgs.nixlore.dev>
In-Reply-To: <570502@nixpkgs.nixlore.dev>
References: <570502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570502/commits/6c697a712dfbdb70bbead8d02bf415e39f80ed0e
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spectral-cube/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/spectral-cube/default.nix b/pkgs/development/python-modules/spectral-cube/default.nix
index 7ba751e32a85..7ae803f315c6 100644
--- a/pkgs/development/python-modules/spectral-cube/default.nix
+++ b/pkgs/development/python-modules/spectral-cube/default.nix
@@ -69,7 +69,11 @@ buildPythonPackage rec {
     "test_reproject_3D_memory"
   ];
 
-  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+  disabledTestPaths = [
+    # This test fails with "Passing a non-Collection iterable to parametrize is deprecated".
+    "spectral_cube/tests/test_casafuncs.py"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # On x86_darwin, this test fails with "Fatal Python error: Aborted"
     # when sandbox = true.
     "spectral_cube/tests/test_visualization.py"
