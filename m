From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] plane: fix nixpkgs-vet and treefmt lint failures
Date: Sat, 04 Jul 2026 13:21:21 +0000
Message-ID: <538373.patch.812aaef3a636@nixpkgs.nixlore.dev>
In-Reply-To: <538373@nixpkgs.nixlore.dev>
References: <538373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538373/commits/812aaef3a636778458142a41f108cd6ef5e0d7dc
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jsonmodels was inserted out of alphabetical order in python-packages.nix
(after jsons instead of after jsonmerge), which treefmt's sort check
rejects. pkgs.plane was also missing strictDeps and __structuredAttrs,
both required by nixpkgs-vet for newly added packages.
---
 pkgs/by-name/pl/plane/package.nix  | 3 +++
 pkgs/top-level/python-packages.nix | 4 ++--
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plane/package.nix b/pkgs/by-name/pl/plane/package.nix
index 6215893cc15a..2e4a76767abe 100644
--- a/pkgs/by-name/pl/plane/package.nix
+++ b/pkgs/by-name/pl/plane/package.nix
@@ -166,6 +166,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/apps/api";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
   dontBuild = true;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8a64ba316bcc..ddc75a8d3f02 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9008,6 +9008,8 @@ self: super: with self; {
 
   jsonmerge = callPackage ../development/python-modules/jsonmerge { };
 
+  jsonmodels = callPackage ../development/python-modules/jsonmodels { };
+
   jsonnet = callPackage ../development/python-modules/jsonnet { };
 
   jsonpatch = callPackage ../development/python-modules/jsonpatch { };
@@ -9036,8 +9038,6 @@ self: super: with self; {
 
   jsons = callPackage ../development/python-modules/jsons { };
 
-  jsonmodels = callPackage ../development/python-modules/jsonmodels { };
-
   jsonschema = callPackage ../development/python-modules/jsonschema { };
 
   jsonschema-path = callPackage ../development/python-modules/jsonschema-path { };
