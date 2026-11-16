From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ssdp: 1.3.2 -> 1.4.0
Date: Mon, 16 Nov 2026 01:39:25 +0000
Message-ID: <588843.patch.19268cbee3e6@nixpkgs.nixlore.dev>
In-Reply-To: <588843@nixpkgs.nixlore.dev>
References: <588843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588843/commits/19268cbee3e62da81a50158fa1126f91afc025e4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/codingjoe/ssdp/compare/1.3.2...1.4.0

Changelog: https://github.com/codingjoe/ssdp/releases/tag/1.4.0
---
 pkgs/development/python-modules/ssdp/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/ssdp/default.nix b/pkgs/development/python-modules/ssdp/default.nix
index 44f0c99d5677..164715087cc2 100644
--- a/pkgs/development/python-modules/ssdp/default.nix
+++ b/pkgs/development/python-modules/ssdp/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  fetchpatch,
   buildPythonPackage,
   click,
   fetchFromGitHub,
@@ -13,24 +12,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ssdp";
-  version = "1.3.2";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "codingjoe";
     repo = "ssdp";
     tag = finalAttrs.version;
-    hash = "sha256-1LO5+lfykaepp+MfS/2mlngobhcV1nZvU19Jb0sbVzk=";
+    hash = "sha256-FwauyVDNTgWlXe6Sm6XNoZ6RMLSV6alq+mVCfVs0vLI=";
   };
 
-  patches = [
-    # Fix CLI test skipping under pytest >= 9.1
-    (fetchpatch {
-      url = "https://github.com/lukegb/ssdp/commit/e5570a13342a2b7271acae1408b37a49e0729e3c.patch";
-      hash = "sha256-RwpsrGRn6rEowwHc39bLO8dVTKJP3d3v7Rr1d8sKYvM=";
-    })
-  ];
-
   build-system = [
     flit-core
     flit-scm
