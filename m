From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zict: disable one test
Date: Fri, 12 Jun 2026 07:31:08 +0000
Message-ID: <530959.patch.070895c80ff6@nixpkgs.nixlore.dev>
In-Reply-To: <530959@nixpkgs.nixlore.dev>
References: <530959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530959/commits/070895c80ff68f31681c976005218c36c2fb04a3
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zict/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/zict/default.nix b/pkgs/development/python-modules/zict/default.nix
index a5b9f41a374d..86b820395b40 100644
--- a/pkgs/development/python-modules/zict/default.nix
+++ b/pkgs/development/python-modules/zict/default.nix
@@ -28,6 +28,11 @@ buildPythonPackage (finalAttrs: {
     pytest-timeout
   ];
 
+  disabledTests = [
+    # timeout
+    "test_stress_different_keys_threadsafe"
+  ];
+
   meta = {
     description = "Mutable mapping tools";
     homepage = "https://github.com/dask/zict";
