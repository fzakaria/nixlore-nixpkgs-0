From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aw-core: 0.5.17 -> 0.5.18
Date: Tue, 13 Oct 2026 02:26:22 +0000
Message-ID: <573451.patch.433b0fb0b004@nixpkgs.nixlore.dev>
In-Reply-To: <573451@nixpkgs.nixlore.dev>
References: <573451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573451/commits/433b0fb0b004652c7a97b22050fee57b719ab65e
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/ActivityWatch/aw-core/releases/tag/v0.5.18
diff: https://github.com/ActivityWatch/aw-core/compare/v0.5.17...v0.5.18

fixes build with peewee v4.
---
 .../python-modules/aw-core/default.nix          | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aw-core/default.nix b/pkgs/development/python-modules/aw-core/default.nix
index 4bad16b4d458..df2e45e030f5 100644
--- a/pkgs/development/python-modules/aw-core/default.nix
+++ b/pkgs/development/python-modules/aw-core/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   poetry-core,
   jsonschema,
   peewee,
@@ -12,13 +13,14 @@
   tomlkit,
   deprecation,
   timeslot,
+  click,
   pytestCheckHook,
   gitUpdater,
 }:
 
 buildPythonPackage rec {
   pname = "aw-core";
-  version = "0.5.17";
+  version = "0.5.18";
 
   pyproject = true;
 
@@ -27,9 +29,19 @@ buildPythonPackage rec {
     owner = "ActivityWatch";
     repo = "aw-core";
     rev = "v${version}";
-    hash = "sha256-bKxf+fqm+6V3JgDluKVpqq5hRL3Z+x8SHMRQmNe8vUA=";
+    hash = "sha256-v5cCV3NFk7oz04WjbHgxQr4I72/gOUQRcARIcz6zXjo=";
   };
 
+  patches = [
+    # Fixes many ParseErrors in tests:
+    # "iso8601.iso8601.ParseError: expected string or bytes-like object, got 'datetime.datetime'"
+    (fetchpatch {
+      name = "datastore-serialize-native-bucket-datetimes.patch";
+      url = "https://github.com/ActivityWatch/aw-core/commit/35a48676069e730684421d6ca56e214b163e1fd9.patch";
+      hash = "sha256-KTMMdTC2kSZ0+8l5zmf+rDGFwyHJvdPzO7eYevCJUpM=";
+    })
+  ];
+
   nativeBuildInputs = [
     poetry-core
   ];
@@ -44,6 +56,7 @@ buildPythonPackage rec {
     tomlkit
     deprecation
     timeslot
+    click
   ];
 
   pythonRelaxDeps = [
