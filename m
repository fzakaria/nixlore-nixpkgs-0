From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] openthread-border-router: use finalAttrs pattern
Date: Wed, 21 Oct 2026 14:30:01 +0000
Message-ID: <576866.patch.4aac38eca8d3@nixpkgs.nixlore.dev>
In-Reply-To: <576866@nixpkgs.nixlore.dev>
References: <576866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576866/commits/4aac38eca8d3d8603e3424a2d9670d9e2f478b79
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/openthread-border-router/package.nix   | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
index e417729167bd..f9e5c42bef43 100644
--- a/pkgs/by-name/op/openthread-border-router/package.nix
+++ b/pkgs/by-name/op/openthread-border-router/package.nix
@@ -15,28 +15,26 @@
   libnftnl,
   libmnl,
 }:
-let
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "openthread-border-router";
   version = "2026.09.0";
 
   src = fetchFromGitHub {
     owner = "openthread";
     repo = "ot-br-posix";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-b/RuAy/A1e5kWJ2x4+/sZ7VDGW1StiXMF/g6kXHSoWQ=";
     fetchSubmodules = true;
   };
 
   frontendModules = buildNpmPackage {
-    pname = "${pname}-frontend";
-    inherit version;
-    src = "${src}/src/web/web-service/frontend";
+    pname = "${finalAttrs.pname}-frontend";
+    inherit (finalAttrs) version;
+    src = "${finalAttrs.src}/src/web/web-service/frontend";
     npmDepsHash = "sha256-8KenFVtfxC0jkfZHHuYeV2Dj2kmzHUQTeACvRtOyZLA=";
     dontNpmBuild = true;
   };
-in
-stdenv.mkDerivation {
-  inherit pname version src;
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -49,7 +47,7 @@ stdenv.mkDerivation {
 
   # Adding npmConfigHook and manually passing fetchNpmDeps was resulting in ENOTCACHED errors
   postConfigure = ''
-    ln -sf ${frontendModules}/lib/node_modules/otbr-web/node_modules ./src/web/web-service/frontend/
+    ln -sf ${finalAttrs.frontendModules}/lib/node_modules/otbr-web/node_modules ./src/web/web-service/frontend/
   '';
 
   buildInputs = [
@@ -83,7 +81,7 @@ stdenv.mkDerivation {
     (lib.cmakeBool "OTBR_TREL" true)
     (lib.cmakeBool "OTBR_NFTABLES" true)
 
-    (lib.cmakeFeature "OTBR_VERSION" version)
+    (lib.cmakeFeature "OTBR_VERSION" finalAttrs.version)
     # otbr-agent aborts on startup with "Vendor name must be set." unless a vendor
     # and product name are baked in at build time.
     (lib.cmakeFeature "OTBR_VENDOR_NAME" "NixOS")
@@ -111,4 +109,4 @@ stdenv.mkDerivation {
     mainProgram = "ot-ctl";
     platforms = lib.platforms.linux;
   };
-}
+})
