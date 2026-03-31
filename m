From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] octodns-providers.hetzner: fix build
Date: Tue, 31 Mar 2026 02:32:07 +0000
Message-ID: <505165.patch.05f14371ca2f@nixpkgs.nixlore.dev>
In-Reply-To: <505165@nixpkgs.nixlore.dev>
References: <505165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505165/commits/05f14371ca2f4ce469a49833014123f7a0ead5b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/octodns/octodns-hetzner/pull/66
---
 .../oc/octodns/providers/hetzner/package.nix   | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/oc/octodns/providers/hetzner/package.nix b/pkgs/by-name/oc/octodns/providers/hetzner/package.nix
index ae896ef726d6..84b2a47fbdec 100644
--- a/pkgs/by-name/oc/octodns/providers/hetzner/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/hetzner/package.nix
@@ -2,11 +2,12 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   hcloud,
   octodns,
   pytestCheckHook,
-  requests,
   requests-mock,
+  requests,
   setuptools,
 }:
 
@@ -22,6 +23,15 @@ buildPythonPackage rec {
     hash = "sha256-aWWT/LShHxWOfNhBr7vCeG9bA6yXEutO2NJic18szL8=";
   };
 
+  patches = [
+    # Update hex comparison to be case insensitive in tests
+    (fetchpatch {
+      name = "octodns-hetzner-pull-66.patch";
+      url = "https://github.com/octodns/octodns-hetzner/commit/d8f7c6c31b13da4c507dd0d3761a1935bf0524e6.patch";
+      hash = "sha256-SPfxVOQOM0I4cRX9WZNCOqM+om6PgosV3/LUOMSw8t4=";
+    })
+  ];
+
   build-system = [
     setuptools
   ];
@@ -39,6 +49,12 @@ buildPythonPackage rec {
     requests-mock
   ];
 
+  pytestFlags = [
+    # Ignore octoDNS 2.0 deprecation warnings
+    "-W"
+    "ignore::DeprecationWarning"
+  ];
+
   meta = {
     description = "Hetzner DNS provider for octoDNS";
     homepage = "https://github.com/octodns/octodns-hetzner/";
