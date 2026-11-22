From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] froide-govplan: fix build
Date: Sun, 22 Nov 2026 16:38:15 +0000
Message-ID: <591778.patch.81b1e76b87f6@nixpkgs.nixlore.dev>
In-Reply-To: <591778@nixpkgs.nixlore.dev>
References: <591778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591778/commits/81b1e76b87f63b6e1e65a256bd1ceaba2191a2bb
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/froide-govplan/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/fr/froide-govplan/package.nix b/pkgs/by-name/fr/froide-govplan/package.nix
index d4cb32d884b1..625fec4e6b37 100644
--- a/pkgs/by-name/fr/froide-govplan/package.nix
+++ b/pkgs/by-name/fr/froide-govplan/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  fetchPnpmDeps,
   makeBinaryWrapper,
   froide,
   gdal,
@@ -13,6 +14,16 @@
 }:
 let
   inherit (froide) python;
+
+  # Pinning older froide version which still compatible with standalone
+  # setup of froide-govplan
+  froideVersion = "0-unstable-2026-08-19";
+  froideSrc = fetchFromGitHub {
+    owner = "okfde";
+    repo = "froide";
+    rev = "a83f2c28e96f15c55f3009cdadbf2a8fcf17fda8";
+    hash = "sha256-hC/CfKh8PTuDiB8PvjdpbOjEVLwVGyR4lxBBcm9vcRg=";
+  };
 in
 python.pkgs.buildPythonApplication rec {
   pname = "froide-govplan";
@@ -78,6 +89,15 @@ python.pkgs.buildPythonApplication rec {
     # Patch froide to avoid loading account module
     (toPythonModule (
       froide.overridePythonAttrs (prev: {
+        version = froideVersion;
+        src = froideSrc;
+        pnpmDeps = fetchPnpmDeps {
+          inherit (prev) pname;
+          version = froideVersion;
+          src = froideSrc;
+          fetcherVersion = 5;
+          hash = "sha256-rxdv06ttnWZ0ve4EAXagd0uc4bni74Mud/tA9WkKzLM=";
+        };
         patches = prev.patches ++ [ ./froide_avoid_loading_account_module.patch ];
         doCheck = false;
       })
