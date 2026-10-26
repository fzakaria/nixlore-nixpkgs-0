From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.hoomd-blue: add debtquity as maintainer
Date: Mon, 26 Oct 2026 01:49:02 +0000
Message-ID: <579046.patch.33667443e034@nixpkgs.nixlore.dev>
In-Reply-To: <579046@nixpkgs.nixlore.dev>
References: <579046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579046/commits/33667443e0344633cbe23fb06abd7fd4395252d1
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* no existing maintainer, will adopt
* cleanup of `meta` attrs
---
 .../development/python-modules/hoomd-blue/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hoomd-blue/default.nix b/pkgs/development/python-modules/hoomd-blue/default.nix
index ef32c771cac4..cd155803c41a 100644
--- a/pkgs/development/python-modules/hoomd-blue/default.nix
+++ b/pkgs/development/python-modules/hoomd-blue/default.nix
@@ -90,10 +90,17 @@ buildPythonPackage (finalAttrs: {
   pytestFlags = [ "hoomd" ];
 
   meta = {
+    description = "Molecular dynamics and Monte Carlo soft matter simulation on GPUs";
+    longDescription = ''
+      HOOMD-blue is a Python package that performs hard particle Monte Carlo simulations of a
+      variety of shape classes and molecular dynamics simulations of particles with a range of pair,
+      bond, angle, and other potentials.
+    '';
     homepage = "https://glotzerlab.engin.umich.edu/software/";
-    description = "HOOMD-blue is a general-purpose particle simulation toolkit";
     changelog = "https://github.com/glotzerlab/hoomd-blue/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.bsd3;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      debtquity
+    ];
   };
 })
