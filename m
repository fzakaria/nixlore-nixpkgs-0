From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.azure-mgmt-containerinstance: fix runtime deps
Date: Fri, 05 Jun 2026 07:18:22 +0000
Message-ID: <528250.patch.77c35b03c60e@nixpkgs.nixlore.dev>
In-Reply-To: <528250@nixpkgs.nixlore.dev>
References: <528250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528250/commits/77c35b03c60e41ed04abf53ff5f9e87ca91d995c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-mgmt-containerinstance/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-containerinstance/default.nix b/pkgs/development/python-modules/azure-mgmt-containerinstance/default.nix
index 2f4d03594e68..e6fae9b43f5c 100644
--- a/pkgs/development/python-modules/azure-mgmt-containerinstance/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-containerinstance/default.nix
@@ -3,10 +3,9 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
-  msrest,
-  msrestazure,
   azure-common,
   azure-mgmt-core,
+  isodate,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -25,10 +24,9 @@ buildPythonPackage (finalAttrs: {
   build-system = [ setuptools ];
 
   dependencies = [
-    msrest
-    msrestazure
     azure-common
     azure-mgmt-core
+    isodate
   ];
 
   # has no tests
