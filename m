From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] openafs: Enable __structuredAttrs, strictDeps
Date: Sun, 06 Dec 2026 22:05:20 +0000
Message-ID: <598486.patch.fad1ec07ddc2@nixpkgs.nixlore.dev>
In-Reply-To: <598486@nixpkgs.nixlore.dev>
References: <598486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598486/commits/fad1ec07ddc2558690776c7b81dad0dc74e75891
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit 179b9b4732ff40678129c798a480d3bf8b69e7c8)
---
 pkgs/by-name/op/openafs/module.nix  | 3 +++
 pkgs/by-name/op/openafs/package.nix | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/by-name/op/openafs/module.nix b/pkgs/by-name/op/openafs/module.nix
index 510c53dfb938..9a27ad87cc77 100644
--- a/pkgs/by-name/op/openafs/module.nix
+++ b/pkgs/by-name/op/openafs/module.nix
@@ -26,6 +26,9 @@ stdenv.mkDerivation {
   version = "${version}-${kernel.modDirVersion}";
   inherit src;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     autoconf
     automake
diff --git a/pkgs/by-name/op/openafs/package.nix b/pkgs/by-name/op/openafs/package.nix
index 18a47d385e45..ffab1e28cbf1 100644
--- a/pkgs/by-name/op/openafs/package.nix
+++ b/pkgs/by-name/op/openafs/package.nix
@@ -47,6 +47,9 @@ stdenv.mkDerivation {
   ]
   ++ lib.optional withTsm ./tsmbac.patch;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [
     autoconf
