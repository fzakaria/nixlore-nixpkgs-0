From: "bileamScheuvens" <benedictbileam@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] address review: maintainer & npmBuildHook
Date: Tue, 09 Jun 2026 14:19:26 +0000
Message-ID: <529960.patch.be123c7166d9@nixpkgs.nixlore.dev>
In-Reply-To: <529960@nixpkgs.nixlore.dev>
References: <529960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529960/commits/be123c7166d9dd708952ff212d9f34fad49a287c
X-GitHub-Login: bileamScheuvens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trackio/default.nix            | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/trackio/default.nix b/pkgs/development/python-modules/trackio/default.nix
index 8f54d7af9a68..8d16681ea1f2 100644
--- a/pkgs/development/python-modules/trackio/default.nix
+++ b/pkgs/development/python-modules/trackio/default.nix
@@ -26,7 +26,7 @@
   nix-update-script,
 }:
 
-buildPythonPackage (finalAttrs: rec {
+buildPythonPackage (finalAttrs: {
   pname = "trackio";
   version = "0.26.0";
   pyproject = true;
@@ -40,20 +40,17 @@ buildPythonPackage (finalAttrs: rec {
   };
 
   npmDeps = fetchNpmDeps {
-    src = "${src}/trackio/frontend";
+    src = "${finalAttrs.src}/trackio/frontend";
     hash = "sha256-q1XMYwmQOULuReHnMdeRT4xzd4WOVsll6xdzv2UMgI8=";
   };
-  npmRoot = "trackio/frontend";
+  env.SKIP_FRONTEND_BUILD = "1";
   nativeBuildInputs = [
     nodejs
     npmHooks.npmConfigHook
+    npmHooks.npmBuildHook
   ];
+  npmRoot = "trackio/frontend";
 
-  preBuild = ''
-    pushd trackio/frontend
-    npm run build
-    popd
-  '';
   build-system = [
     hatchling
   ];
@@ -103,6 +100,6 @@ buildPythonPackage (finalAttrs: rec {
     homepage = "https://github.com/gradio-app/trackio";
     changelog = "https://github.com/gradio-app/trackio/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ bileam ];
   };
 })
