From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.qcs-sdk-python: 0.21.18 -> 0.21.19
Date: Fri, 03 Oct 2025 11:58:15 +0000
Message-ID: <448218.patch.f8ee30901a9e@nixpkgs.nixlore.dev>
In-Reply-To: <448218@nixpkgs.nixlore.dev>
References: <448218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448218/commits/f8ee30901a9ef6d7f8cfb2003fbf72c5e745036f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rigetti/qcs-sdk-rust/compare/python/v0.21.18...python/v0.21.19

Changelog: https://github.com/rigetti/qcs-sdk-rust/blob/python/v0.21.19/crates/python/CHANGELOG.md
---
 .../python-modules/qcs-sdk-python/default.nix   | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/qcs-sdk-python/default.nix b/pkgs/development/python-modules/qcs-sdk-python/default.nix
index bded61ec97cd..208ee5f1fa7b 100644
--- a/pkgs/development/python-modules/qcs-sdk-python/default.nix
+++ b/pkgs/development/python-modules/qcs-sdk-python/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  gitUpdater,
   opentelemetry-api,
   opentelemetry-sdk,
   pytest-asyncio,
@@ -11,25 +11,24 @@
   qcs-api-client-common,
   quil,
   rustPlatform,
-  libiconv,
   syrupy,
 }:
 
 buildPythonPackage rec {
   pname = "qcs-sdk-python";
-  version = "0.21.18";
+  version = "0.21.19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rigetti";
     repo = "qcs-sdk-rust";
     tag = "python/v${version}";
-    hash = "sha256-uN9SQnQR5y4gyJeQI5H04hT1OL1ZQBwCdz8GkNMMTLY=";
+    hash = "sha256-116+DbsvLBNWjyeGcm3+zrmY9HKWONii2Me0XjEGACo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-PqQMG8RKF8Koz796AeoG/X9SeL1TruwOVPqwfKuq984=";
+    hash = "sha256-+F7PRBg73GFSeUCmt5NWa+gBhuZU5J7F5TGqRJKqwGc=";
   };
 
   buildAndTestSubdir = "crates/python";
@@ -48,10 +47,6 @@ buildPythonPackage rec {
     tracing-opentelemetry = [ opentelemetry-api ];
   };
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
-  ];
-
   nativeCheckInputs = [
     opentelemetry-sdk
     pytest-asyncio
@@ -72,6 +67,10 @@ buildPythonPackage rec {
     "test_qvm_tracing"
   ];
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "python/v";
+  };
+
   meta = {
     changelog = "https://github.com/rigetti/qcs-sdk-rust/blob/${src.tag}/crates/python/CHANGELOG.md";
     description = "Python interface for the QCS Rust SDK";
