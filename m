From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.pysam: add nix-update-script
Date: Sun, 31 Aug 2025 10:09:34 +0000
Message-ID: <438849.patch.8500e52278ab@nixpkgs.nixlore.dev>
In-Reply-To: <438849@nixpkgs.nixlore.dev>
References: <438849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438849/commits/8500e52278abc5fdcd72078eec686a76813a01e2
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: László Kupcsik <dev@biobits.be>
---
 pkgs/development/python-modules/pysam/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
index 3553d9540381..da739b495b11 100644
--- a/pkgs/development/python-modules/pysam/default.nix
+++ b/pkgs/development/python-modules/pysam/default.nix
@@ -13,6 +13,7 @@
   setuptools,
   samtools,
   zlib,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -79,6 +80,8 @@ buildPythonPackage rec {
     "pysam.libcsamtools"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Python module for reading, manipulating and writing genome data sets";
     downloadPage = "https://github.com/pysam-developers/pysam";
