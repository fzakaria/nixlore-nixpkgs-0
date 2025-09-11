From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyworxcloud: 4.1.46 -> 5.0.0
Date: Thu, 11 Sep 2025 17:31:58 +0000
Message-ID: <442111.patch.c0c80a7cfbb8@nixpkgs.nixlore.dev>
In-Reply-To: <442111@nixpkgs.nixlore.dev>
References: <442111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442111/commits/c0c80a7cfbb836a75132c6b1876c3c805c2f713f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/MTrab/pyworxcloud/releases/tag/v5.0.0
---
 pkgs/development/python-modules/pyworxcloud/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyworxcloud/default.nix b/pkgs/development/python-modules/pyworxcloud/default.nix
index d0f511b91bae..b136a788e5d0 100644
--- a/pkgs/development/python-modules/pyworxcloud/default.nix
+++ b/pkgs/development/python-modules/pyworxcloud/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  awsiotsdk,
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
@@ -10,19 +11,20 @@
 
 buildPythonPackage rec {
   pname = "pyworxcloud";
-  version = "4.1.46";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MTrab";
     repo = "pyworxcloud";
     tag = "v${version}";
-    hash = "sha256-JRmAARfmGRWdUj4J2CqUaRd+S9itZgCxqbRl78Iub+o=";
+    hash = "sha256-eyMMtLgJuBIuPCyenYrHaRQIrb2tzPaIzM2UCAPPqDg=";
   };
 
   build-system = [ poetry-core ];
 
   dependencies = [
+    awsiotsdk
     paho-mqtt
     requests
     urllib3
