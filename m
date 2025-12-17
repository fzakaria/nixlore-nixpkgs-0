From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sbom4files: Set meta.mainProgram in python3Packages.sbom4files instead
Date: Wed, 17 Dec 2025 11:18:14 +0000
Message-ID: <471631.patch.ba5ce84b5c2c@nixpkgs.nixlore.dev>
In-Reply-To: <471631@nixpkgs.nixlore.dev>
References: <471631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471631/commits/ba5ce84b5c2cd6b7d9d57d52b2bd65eabffc4925
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quote from NixOS 25.11 release notes:

> meta.mainProgram is now used to determine the NIX_MAIN_PROGRAM environment variable. This means that changing it can now lead to a package rebuild.

Make sbom4files and python3Packages.sbom4files the same derivation again.
---
 pkgs/by-name/sb/sbom4files/package.nix                 | 4 +---
 pkgs/development/python-modules/sbom4files/default.nix | 1 +
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sb/sbom4files/package.nix b/pkgs/by-name/sb/sbom4files/package.nix
index e02ab1880926..46a151b7f97a 100644
--- a/pkgs/by-name/sb/sbom4files/package.nix
+++ b/pkgs/by-name/sb/sbom4files/package.nix
@@ -2,6 +2,4 @@
   python3Packages,
 }:
 
-(python3Packages.toPythonApplication python3Packages.sbom4files).overrideAttrs (previousAttrs: {
-  meta.mainProgram = "sbom4files";
-})
+python3Packages.toPythonApplication python3Packages.sbom4files
diff --git a/pkgs/development/python-modules/sbom4files/default.nix b/pkgs/development/python-modules/sbom4files/default.nix
index c5655d03a27f..8c882d48642d 100644
--- a/pkgs/development/python-modules/sbom4files/default.nix
+++ b/pkgs/development/python-modules/sbom4files/default.nix
@@ -37,6 +37,7 @@ buildPythonPackage rec {
     description = "SBOM generator for files within a directory";
     homepage = "https://github.com/anthonyharrison/sbom4files";
     license = lib.licenses.asl20;
+    mainProgram = "sbom4files";
     maintainers = [ ];
   };
 }
