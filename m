From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/44] python3Packages.swift: build from source
Date: Thu, 29 Oct 2026 07:39:37 +0000
Message-ID: <580416.patch.2a24e96cbe3d@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/2a24e96cbe3df200d9b39825694ec81a97e5f57c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swift/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/swift/default.nix b/pkgs/development/python-modules/swift/default.nix
index e7232823d722..cd5c8c327050 100644
--- a/pkgs/development/python-modules/swift/default.nix
+++ b/pkgs/development/python-modules/swift/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   boto3,
   cryptography,
   eventlet,
@@ -27,11 +27,16 @@ buildPythonPackage (finalAttrs: {
   version = "2.38.3";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-Vhsvisxc6DSgorrCAOjM2HhMtcSp43MYgdLmbexLYAY=";
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "swift";
+    tag = finalAttrs.version;
+    hash = "sha256-EzG3P6If2Rjj6ufEbOQFKe8LOterWef+C1xRJEwM4tg=";
   };
 
+  # Manually set version since pbr wants to get it from git (not in a tarball)
+  env.PBR_VERSION = finalAttrs.version;
+
   nativeBuildInputs = [ installShellFiles ];
 
   build-system = [
