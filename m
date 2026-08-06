From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mike: fix build
Date: Thu, 06 Aug 2026 02:38:28 +0000
Message-ID: <549730.patch.513ba9678da9@nixpkgs.nixlore.dev>
In-Reply-To: <549730@nixpkgs.nixlore.dev>
References: <549730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549730/commits/513ba9678da9e6341ee9a1657c2d2cf7dd7a1120
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/340743830/step/1/log
---
 pkgs/development/python-modules/mike/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/mike/default.nix b/pkgs/development/python-modules/mike/default.nix
index c70a415d9d55..4cd526cd0543 100644
--- a/pkgs/development/python-modules/mike/default.nix
+++ b/pkgs/development/python-modules/mike/default.nix
@@ -16,6 +16,7 @@
   git,
   shtab,
   stdenv,
+  fetchpatch,
 }:
 
 buildPythonPackage rec {
@@ -30,6 +31,14 @@ buildPythonPackage rec {
     hash = "sha256-+QFtInHma433XI4EcMTpFKZVdk+x2JREo73qM35G0pQ=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-shtab-unit-tests.patch";
+      url = "https://github.com/jimporter/mike/commit/22ccb5f6d6e53285845d38a9559afab7248b5c9b.patch";
+      hash = "sha256-hzTNkdq283+ybw0Fn5vIEMtgH7F1gt84ZzwL3Ru+5MY=";
+    })
+  ];
+
   build-system = [
     setuptools
   ];
