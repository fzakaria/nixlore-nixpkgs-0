From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.oslo-metrics: 0.14.0 -> 0.16.0, fetch from github
Date: Sun, 07 Jun 2026 14:49:31 +0000
Message-ID: <529159.patch.f577430c91aa@nixpkgs.nixlore.dev>
In-Reply-To: <529159@nixpkgs.nixlore.dev>
References: <529159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529159/commits/f577430c91aab51181c0ec1868736559c69112fa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also for 0.14.0 the hashes where not updated by accident.

(cherry picked from commit 36f78d2a1592613cfd7f626174a02599fe8c44b3)
---
 .../python-modules/oslo-metrics/default.nix           | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-metrics/default.nix b/pkgs/development/python-modules/oslo-metrics/default.nix
index bcae5f3b226f..a4f266cac69f 100644
--- a/pkgs/development/python-modules/oslo-metrics/default.nix
+++ b/pkgs/development/python-modules/oslo-metrics/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitea,
+  fetchFromGitHub,
 
   # build-system
   pbr,
@@ -19,15 +19,14 @@
 
 buildPythonPackage rec {
   pname = "oslo-metrics";
-  version = "0.14.0";
+  version = "0.16.0";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "opendev.org";
+  src = fetchFromGitHub {
     owner = "openstack";
     repo = "oslo.metrics";
     tag = version;
-    hash = "sha256-PiMrfVWRV3GQPJ7PnXzhAdTncXcFDPZFd+sMHVr65UU=";
+    hash = "sha256-LV4NGHs0lBtktjzboOsPOnA56QqjnaKwtGGdy5WlW6Q=";
   };
 
   env.PBR_VERSION = version;
@@ -58,7 +57,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "OpenStack library for collecting metrics from Oslo libraries";
-    homepage = "https://opendev.org/openstack/oslo.metrics";
+    homepage = "https://github.com/openstack/oslo.metrics";
     license = lib.licenses.asl20;
     teams = [ lib.teams.openstack ];
   };
