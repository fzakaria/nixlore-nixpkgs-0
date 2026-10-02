From: =?utf-8?q?David_L=C3=B3pez?= <hola@devel0pez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pysail: 0.7.1 -> 0.7.2
Date: Fri, 02 Oct 2026 05:13:26 +0000
Message-ID: <569298.patch.6b7416ab6d6a@nixpkgs.nixlore.dev>
In-Reply-To: <569298@nixpkgs.nixlore.dev>
References: <569298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569298/commits/6b7416ab6d6a29918486c44a0f58e8d13cb3020f
X-GitHub-Login: davidlghellin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inherit version, src and cargoDeps from sail, which is built from the
same source tree, so both packages stay in sync. Drop the update script
and mark the package to be skipped by nixpkgs-update.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/pysail/default.nix         | 24 ++++---------------
 1 file changed, 4 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/pysail/default.nix b/pkgs/development/python-modules/pysail/default.nix
index 60e48aaea6c2..8081bf3097be 100644
--- a/pkgs/development/python-modules/pysail/default.nix
+++ b/pkgs/development/python-modules/pysail/default.nix
@@ -1,11 +1,10 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
   rustPlatform,
-  nix-update-script,
   testers,
   pysail,
+  sail,
 
   protoc,
   protobuf,
@@ -13,21 +12,9 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysail";
-  version = "0.7.1";
+  inherit (sail) version src cargoDeps; # nixpkgs-update: no auto update
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "lakehq";
-    repo = "sail";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-UJP2d56IF0h9s/kZhNWVkCp/YfTf1RpQStM1NjzJKK4=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) pname src version;
-    hash = "sha256-a0NOVMH5dObFpwUaEsB6w66XVSjnWQRiK5i/KylEgAU=";
-  };
-
   # The `generate-import-lib` PyO3 feature only matters when building Windows
   # import libraries; on other platforms it just pulls in the `python3-dll-a`
   # crate, which is not vendored. Drop it so the offline maturin build resolves.
@@ -55,11 +42,8 @@ buildPythonPackage (finalAttrs: {
   # heavyweight optional dependencies (pyspark-client, duckdb, ...).
   doCheck = false;
 
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = pysail;
-    };
+  passthru.tests.version = testers.testVersion {
+    package = pysail;
   };
 
   meta = {
