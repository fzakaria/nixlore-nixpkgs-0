From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/44] i3-resurrect: modernize derivation
Date: Wed, 18 Feb 2026 16:33:00 +0000
Message-ID: <491803.patch.f0cfc2426ea1@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/f0cfc2426ea1a32a8f49a3b0b26cc6a8e757c3b2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3-resurrect/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/i3/i3-resurrect/package.nix b/pkgs/by-name/i3/i3-resurrect/package.nix
index 3966dce0fec5..7c2baf3df792 100644
--- a/pkgs/by-name/i3/i3-resurrect/package.nix
+++ b/pkgs/by-name/i3/i3-resurrect/package.nix
@@ -6,17 +6,21 @@
   xdotool,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "i3-resurrect";
   version = "1.4.5";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-13FKRvEE4vHq5G51G1UyBnfNiWeS9Q/SYCG16E1Sn4c=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = [
     python3Packages.click
     python3Packages.psutil
     xprop
@@ -35,4 +39,4 @@ python3Packages.buildPythonApplication rec {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ magnetophon ];
   };
-}
+})
