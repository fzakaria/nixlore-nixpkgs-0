From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.xstatic-jquery-ui: modernize
Date: Thu, 25 Jun 2026 10:48:16 +0000
Message-ID: <535239.patch.651cd7fd7d1d@nixpkgs.nixlore.dev>
In-Reply-To: <535239@nixpkgs.nixlore.dev>
References: <535239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535239/commits/651cd7fd7d1d9b244f289c3c92e899443871a5b9
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xstatic-jquery-ui/default.nix     | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/xstatic-jquery-ui/default.nix b/pkgs/development/python-modules/xstatic-jquery-ui/default.nix
index 24507b96d3d0..56ef542084f1 100644
--- a/pkgs/development/python-modules/xstatic-jquery-ui/default.nix
+++ b/pkgs/development/python-modules/xstatic-jquery-ui/default.nix
@@ -6,15 +6,17 @@
   xstatic-jquery,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "xstatic-jquery-ui";
   version = "1.13.0.1";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     pname = "XStatic-jquery-ui";
-    inherit version;
-    sha256 = "3697e5f0ef355b8f4a1c724221592683c2db031935cbb57b46224eef474bd294";
+    inherit (finalAttrs) version;
+    hash = "sha256-Npfl8O81W49KHHJCIVkmg8LbAxk1y7V7RiJO70dL0pQ=";
   };
 
   build-system = [ setuptools ];
@@ -24,10 +26,12 @@ buildPythonPackage rec {
 
   dependencies = [ xstatic-jquery ];
 
+  pythonImportsCheck = [ "xstatic.pkg.jquery_ui" ];
+
   meta = {
     homepage = "https://jqueryui.com/";
     description = "jquery-ui packaged static files for python";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ makefu ];
   };
-}
+})
