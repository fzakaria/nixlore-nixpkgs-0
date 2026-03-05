From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.typedmonarchmoney: 0.4.4 -> 0.5.0
Date: Thu, 05 Mar 2026 05:38:42 +0000
Message-ID: <496789.patch.55284d966cba@nixpkgs.nixlore.dev>
In-Reply-To: <496789@nixpkgs.nixlore.dev>
References: <496789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496789/commits/55284d966cbaa0a64154a1471c4e95af91f87b2d
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched build system from poetry-core to hatchling and dependency from
monarchmoney to monarchmoneycommunity, following upstream changes.

https://github.com/jeeftor/monarchmoney-typed/releases/tag/v0.5.0
---
 .../typedmonarchmoney/default.nix             | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/typedmonarchmoney/default.nix b/pkgs/development/python-modules/typedmonarchmoney/default.nix
index ebde8735c40e..6035806e06f9 100644
--- a/pkgs/development/python-modules/typedmonarchmoney/default.nix
+++ b/pkgs/development/python-modules/typedmonarchmoney/default.nix
@@ -2,28 +2,28 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
-  monarchmoney,
+  hatchling,
+  monarchmoneycommunity,
   rich,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "typedmonarchmoney";
-  version = "0.4.4";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jeeftor";
     repo = "monarchmoney-typed";
-    tag = "v${version}";
-    hash = "sha256-AM6d7oecKf5aG8zO3I6BGY3/rgtrdzNabCwX8AOlEs4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pe/j6UnW9N3x/TYp4VyyVTwk2hTGHLTlnEYL6MNziuw=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
-    monarchmoney
+    monarchmoneycommunity
     rich
   ];
 
@@ -34,8 +34,8 @@ buildPythonPackage rec {
   meta = {
     description = "Typed wrapper around the Monarch Money API";
     homepage = "https://github.com/jeeftor/monarchmoney-typed";
-    changelog = "https://github.com/jeeftor/monarchmoney-typed/releases/tag/v${version}";
+    changelog = "https://github.com/jeeftor/monarchmoney-typed/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.jamiemagee ];
   };
-}
+})
