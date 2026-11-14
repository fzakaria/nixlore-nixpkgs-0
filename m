From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysim: use unversioned cmd2
Date: Sat, 14 Nov 2026 20:41:05 +0000
Message-ID: <588340.patch.158c58061f18@nixpkgs.nixlore.dev>
In-Reply-To: <588340@nixpkgs.nixlore.dev>
References: <588340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588340/commits/158c58061f183090124a173d114174fb7ba3c7fd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysim/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysim/default.nix b/pkgs/development/python-modules/pysim/default.nix
index a1340254029c..c67f89803f44 100644
--- a/pkgs/development/python-modules/pysim/default.nix
+++ b/pkgs/development/python-modules/pysim/default.nix
@@ -3,7 +3,7 @@
   asn1tools,
   bidict,
   buildPythonPackage,
-  cmd2_3,
+  cmd2,
   colorlog,
   construct,
   cryptography,
@@ -47,7 +47,7 @@ buildPythonPackage {
   propagatedBuildInputs = [
     asn1tools
     bidict
-    cmd2_3
+    cmd2
     colorlog
     construct
     cryptography
@@ -82,5 +82,11 @@ buildPythonPackage {
     homepage = "https://github.com/osmocom/pysim";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ jeyemwey ];
+    problems = lib.optionalAttrs (lib.versionAtLeast cmd2.version "4") {
+      broken.message = ''
+        pySim currently requires cmd2 >= 2.6.2, < 4, see: https://gitea.osmocom.org/sim-card/pysim/src/commit/9aa8934da2415b161eb9726adad2ba7b4f35d1a7/setup.py#L24
+        Tracking issue for updating to cmd2 version 4: https://osmocom.org/issues/7118
+      '';
+    };
   };
 }
