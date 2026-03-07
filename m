From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cgal: disable broken example/test
Date: Sat, 07 Mar 2026 13:16:30 +0000
Message-ID: <497554.patch.7ac61a08b04a@nixpkgs.nixlore.dev>
In-Reply-To: <497554@nixpkgs.nixlore.dev>
References: <497554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497554/commits/7ac61a08b04a0284bafa7eb94114afc71f99f3c3
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cgal/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/cgal/default.nix b/pkgs/development/python-modules/cgal/default.nix
index 127651984f31..aedab3c3c09f 100644
--- a/pkgs/development/python-modules/cgal/default.nix
+++ b/pkgs/development/python-modules/cgal/default.nix
@@ -76,6 +76,12 @@ buildPythonPackage rec {
     done
   '';
 
+  preCheck = ''
+    # CGAL_Alpha_wrap_3.alpha_wrap_3(...) fails with a segmentation fault
+    # https://github.com/CGAL/cgal-swig-bindings/issues/306
+    rm examples/python/test_aw3.py
+  '';
+
   checkPhase = ''
     runHook preCheck
     (cd examples/python/
