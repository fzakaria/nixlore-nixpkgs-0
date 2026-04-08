From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.netbox-plugin-prometheus-sd: migrate to finalAttrs
Date: Wed, 08 Apr 2026 10:51:19 +0000
Message-ID: <507856.patch.53756dd54ee8@nixpkgs.nixlore.dev>
In-Reply-To: <507856@nixpkgs.nixlore.dev>
References: <507856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507856/commits/53756dd54ee8845bb7f60c672a96e012620d6a42
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../netbox-interface-synchronization/default.nix          | 7 ++++++-
 .../netbox-plugin-prometheus-sd/default.nix               | 8 ++++----
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/netbox-interface-synchronization/default.nix b/pkgs/development/python-modules/netbox-interface-synchronization/default.nix
index 1ed00a95154a..7cd73a59d825 100644
--- a/pkgs/development/python-modules/netbox-interface-synchronization/default.nix
+++ b/pkgs/development/python-modules/netbox-interface-synchronization/default.nix
@@ -1,12 +1,15 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
   django,
+  fetchFromGitHub,
   netaddr,
   netbox,
+  numpy,
+  requests,
   setuptools,
 }:
+
 buildPythonPackage rec {
   pname = "netbox-interface-synchronization";
   version = "4.1.7";
@@ -24,6 +27,8 @@ buildPythonPackage rec {
   dependencies = [
     django
     netaddr
+    requests
+    numpy
   ];
 
   # netbox is required for the pythonImportsCheck; plugin does not provide unit tests
diff --git a/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix b/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
index fe69526e3124..b125e7af9daa 100644
--- a/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
+++ b/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
@@ -8,7 +8,7 @@
   poetry-core,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "netbox-plugin-prometheus-sd";
   version = "1.3.0";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "FlxPeters";
     repo = "netbox-plugin-prometheus-sd";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-2SVfWkw6/AkDihWp9chU8rTqLiSn9ax4uLaK1xydfGM=";
   };
 
@@ -43,8 +43,8 @@ buildPythonPackage rec {
   meta = {
     description = "Netbox plugin to provide Netbox entires to Prometheus HTTP service discovery";
     homepage = "https://github.com/FlxPeters/netbox-plugin-prometheus-sd";
-    changelog = "https://github.com/FlxPeters/netbox-plugin-prometheus-sd/releases/tag/${src.tag}";
+    changelog = "https://github.com/FlxPeters/netbox-plugin-prometheus-sd/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ xanderio ];
   };
-}
+})
