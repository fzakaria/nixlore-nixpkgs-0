From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.netbox-prometheus-sd: cleanup, fix on python>=3.14
Date: Tue, 14 Apr 2026 21:03:52 +0000
Message-ID: <510097.patch.aeb60e62921f@nixpkgs.nixlore.dev>
In-Reply-To: <510097@nixpkgs.nixlore.dev>
References: <510097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510097/commits/aeb60e62921fd3eb4b42183fae559c56130bd799
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../netbox-plugin-prometheus-sd/default.nix            | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix b/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
index b125e7af9daa..88df9778b8e2 100644
--- a/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
+++ b/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
@@ -1,11 +1,16 @@
 {
   lib,
   buildPythonPackage,
-  django,
   fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  django,
   netaddr,
   netbox,
-  poetry-core,
+  psycopg,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -30,6 +35,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     django
     netaddr
+    psycopg # not specified in pyproject.toml, but required at import time
   ];
 
   nativeCheckInputs = [ netbox ];
