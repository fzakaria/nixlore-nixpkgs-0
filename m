From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.matscipy: fix build
Date: Fri, 31 Jul 2026 10:53:21 +0000
Message-ID: <547712.patch.278438ff649b@nixpkgs.nixlore.dev>
In-Reply-To: <547712@nixpkgs.nixlore.dev>
References: <547712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547712/commits/278438ff649b0976f8d06c5a15720fd024b4b9f8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/matscipy/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/matscipy/default.nix b/pkgs/development/python-modules/matscipy/default.nix
index 9183f200e54d..57bb0f26b894 100644
--- a/pkgs/development/python-modules/matscipy/default.nix
+++ b/pkgs/development/python-modules/matscipy/default.nix
@@ -84,6 +84,14 @@ buildPythonPackage (finalAttrs: {
         --replace-fail \
           "[pytest]" \
           "[tool:pytest]"
+    ''
+    # `disp` argument was removed from `scipy.linalg.sqrtm` in scipy 1.16.
+    # `disp=True` was the default behaviour (return only the matrix), so it can be dropped.
+    + ''
+      substituteInPlace matscipy/cauchy_born.py \
+        --replace-fail \
+          "sqrtm(Usqr, disp=True)" \
+          "sqrtm(Usqr)"
     '';
 
   build-system = [
