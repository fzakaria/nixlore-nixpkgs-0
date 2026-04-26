From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.equinox: disable flaky test
Date: Sun, 26 Apr 2026 21:02:13 +0000
Message-ID: <513784.patch.6c7cf945c150@nixpkgs.nixlore.dev>
In-Reply-To: <513784@nixpkgs.nixlore.dev>
References: <513784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513784/commits/6c7cf945c15067e2608c1846d9ea701ca326a3a0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/equinox/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/equinox/default.nix b/pkgs/development/python-modules/equinox/default.nix
index 4cfb141ecdb0..2c71c42b3861 100644
--- a/pkgs/development/python-modules/equinox/default.nix
+++ b/pkgs/development/python-modules/equinox/default.nix
@@ -59,6 +59,12 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "equinox" ];
 
+  disabledTests = [
+    # Flaky under heavy load:
+    #   AssertionError: Non-linear scaling detected: ratio=1.56
+    "test_speed_buffer_while"
+  ];
+
   meta = {
     description = "JAX library based around a simple idea: represent parameterised functions (such as neural networks) as PyTrees";
     changelog = "https://github.com/patrick-kidger/equinox/releases/tag/${finalAttrs.src.tag}";
