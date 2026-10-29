From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/44] python3Packages.otcextensions: use finalAttrs
Date: Thu, 29 Oct 2026 07:39:17 +0000
Message-ID: <580416.patch.8d0da6277bbf@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/8d0da6277bbf914912fdd3455b7f63c8d2bca51f
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/otcextensions/default.nix          | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/otcextensions/default.nix b/pkgs/development/python-modules/otcextensions/default.nix
index a2e9094e752b..c96a5da6d079 100644
--- a/pkgs/development/python-modules/otcextensions/default.nix
+++ b/pkgs/development/python-modules/otcextensions/default.nix
@@ -17,7 +17,7 @@
   stestrCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "otcextensions";
   version = "0.34.8";
   pyproject = true;
@@ -25,11 +25,12 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "opentelekomcloud";
     repo = "python-otcextensions";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-dkAF0UXD0cpktSqDsYbpHO8IzKRdHx85MOp4aelbbgo=";
   };
 
-  env.PBR_VERSION = version;
+  # Manually set version since pbr wants to get it from git (not in a tarball)
+  env.PBR_VERSION = finalAttrs.version;
 
   build-system = [
     pbr
@@ -74,8 +75,8 @@ buildPythonPackage rec {
   meta = {
     description = "OpenStack SDK and client extensions for Open Telekom Cloud services";
     homepage = "https://github.com/opentelekomcloud/python-otcextensions";
-    changelog = "https://github.com/opentelekomcloud/python-otcextensions/releases/tag/${version}";
+    changelog = "https://github.com/opentelekomcloud/python-otcextensions/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     teams = [ lib.teams.openstack ];
   };
-}
+})
