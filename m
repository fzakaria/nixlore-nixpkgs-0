From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.glean-sdk: 64.0.0 -> 69.0.0, fix build
Date: Sun, 12 Jul 2026 22:11:07 +0000
Message-ID: <541224.patch.7a693d582e36@nixpkgs.nixlore.dev>
In-Reply-To: <541224@nixpkgs.nixlore.dev>
References: <541224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541224/commits/7a693d582e3645318fd8848eb0a9ed76aa926309
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/glean-sdk/default.nix      | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/glean-sdk/default.nix b/pkgs/development/python-modules/glean-sdk/default.nix
index 69d8006deb40..89e3ba32a2bb 100644
--- a/pkgs/development/python-modules/glean-sdk/default.nix
+++ b/pkgs/development/python-modules/glean-sdk/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   glean-parser,
+  nix-update-script,
   pytest-localserver,
   pytestCheckHook,
   rustPlatform,
@@ -11,23 +12,27 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "glean-sdk";
-  version = "64.0.0";
+  version = "69.0.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "glean";
-    rev = "v${version}";
-    hash = "sha256-6UAZkVBxFJ1CWRn9enCLBBidIugAtxP7stbYlhh1ArA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KLYGbnKxuokvV/TBXLl1oplbTJkqMblh14daWalVz0M=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
-    hash = "sha256-Ppc+6ex3yLC4xuhbZGZDKLqxDjSdGpgrLDpbbbqMgPY=";
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-Vmxt8cRvkj0xEOc/WGDUxeQfH0uBvvboKc43ClqqEaQ=";
   };
 
+  dontStrip = true;
+
   build-system = [
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
@@ -56,10 +61,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "glean" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     broken = stdenv.hostPlatform.isDarwin;
     description = "Telemetry client libraries and are a part of the Glean project";
     homepage = "https://mozilla.github.io/glean/book/index.html";
+    maintainers = with lib.maintainers; [ choco98 ];
     license = lib.licenses.mpl20;
   };
-}
+})
