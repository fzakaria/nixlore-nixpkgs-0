From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.deeptoolsintervals: modernize
Date: Mon, 07 Sep 2026 11:59:37 +0000
Message-ID: <560863.patch.6795e0dfffe1@nixpkgs.nixlore.dev>
In-Reply-To: <560863@nixpkgs.nixlore.dev>
References: <560863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560863/commits/6795e0dfffe1f7c2c1139c9d66114019db763522
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deeptoolsintervals/default.nix    | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/deeptoolsintervals/default.nix b/pkgs/development/python-modules/deeptoolsintervals/default.nix
index 9a3889e17831..f94a2f59d303 100644
--- a/pkgs/development/python-modules/deeptoolsintervals/default.nix
+++ b/pkgs/development/python-modules/deeptoolsintervals/default.nix
@@ -8,14 +8,16 @@
   xz,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "deeptoolsintervals";
   version = "0.1.9";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "1xnl80nblysj6dylj4683wgrfa425rkx4dp5k65hvwdns9pw753x";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-fZTDb9K28Q2LmeU20mcugiiXHx/IEEl9M1J7uixA1PY=";
   };
 
   build-system = [ setuptools ];
@@ -27,9 +29,11 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytest ];
 
+  pythonImportsCheck = [ "deeptoolsintervals" ];
+
   meta = {
     homepage = "https://deeptools.readthedocs.io/en/develop";
     description = "Helper library for deeptools";
     license = lib.licenses.mit;
   };
-}
+})
