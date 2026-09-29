From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] trailbase: 0.34.1 -> 0.35.7
Date: Tue, 29 Sep 2026 15:29:49 +0000
Message-ID: <568299.patch.74cbbd0d6f36@nixpkgs.nixlore.dev>
In-Reply-To: <568299@nixpkgs.nixlore.dev>
References: <568299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568299/commits/74cbbd0d6f36b3a5f523bd52730ab0dbcb309f78
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/trailbaseio/trailbase/releases/tag/v0.35.7
---
 pkgs/by-name/tr/trailbase/package.nix         | 21 +++++++++++----
 .../python-modules/trailbase/default.nix      | 16 ++++++++++++
 .../trailbase/use-packaged-server.patch       | 26 ++++++++++---------
 3 files changed, 46 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/tr/trailbase/package.nix b/pkgs/by-name/tr/trailbase/package.nix
index cfc9adc2af92..45da2e9312b7 100644
--- a/pkgs/by-name/tr/trailbase/package.nix
+++ b/pkgs/by-name/tr/trailbase/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   fetchPnpmDeps,
@@ -7,6 +8,7 @@
   protobuf,
   cmake,
   cacert,
+  python3,
   geos,
   nodejs,
   pnpm_11,
@@ -22,15 +24,16 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "trailbase";
-  version = "0.34.1";
+  version = "0.35.7";
 
   __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "trailbaseio";
     repo = "trailbase";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qJm1vQYhE/kVZL4bUC2pMHGjw9h4E9QGZ00qwEi3los=";
+    hash = "sha256-LMTL1pdfJIZ8yVeI4B2xQEK+id5jYT9NkvLYv1K2MaM=";
     fetchSubmodules = true;
     fetchTags = true; # required for `git describe`. implies `leaveDotGit`
     postFetch = ''
@@ -49,7 +52,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "Some(\"$(cat describe.txt)\".to_string())"
   '';
 
-  cargoHash = "sha256-6wKehsvQRt6bVO3lZ6ELKG0gjPGIY+2gic9ZMaaVlEo=";
+  cargoHash = "sha256-TbLbs/OLqy5lR0BowyKhRWoWIXCIXUw4nUf6oPF4OQc=";
 
   patches = [ ./skip-pnpm-install.patch ];
 
@@ -69,7 +72,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-Au7sk21kljyzhIVGeUVjKX68CatQI5Zaflr/1KpR2SE=";
+    hash = "sha256-BYuL30m62vPoNdnJrsZxJK4G7+FlR/gsPSsxf9ZVsK8=";
   };
 
   # wasmtime's cargo-auditable build is broken:
@@ -98,13 +101,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # reqwest/rustls refuses to build a client without a CA bundle,
   # even for the local HTTP OAuth mock.
-  nativeCheckInputs = [ cacert ];
+  nativeCheckInputs = [
+    cacert
+    python3
+  ];
 
   # Full client e2e needs a seeded depot, WASM guests, and email.
   # The NixOS test covers login + record CRUD against the packaged server.
   checkFlags = [
     "--skip=login_anonymous_test" # fails with HttpStatus(500, None)
     "--skip=register_test" # fails with HttpStatus(424, None)
+    "--skip=postgres" # requires Docker/testcontainers
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--skip=test_https_serving" # only runs on Linux
+    "--skip=subscription_performance_test" # fails with no buffer space available
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
diff --git a/pkgs/development/python-modules/trailbase/default.nix b/pkgs/development/python-modules/trailbase/default.nix
index cb196c7628fe..98d9b233c245 100644
--- a/pkgs/development/python-modules/trailbase/default.nix
+++ b/pkgs/development/python-modules/trailbase/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   poetry-core,
   httpx,
@@ -16,11 +17,26 @@ buildPythonPackage (finalAttrs: {
   version = "0.7.4";
   pyproject = true;
 
+  __darwinAllowLocalNetworking = true;
+
   src = trailbase.src;
   sourceRoot = "${finalAttrs.src.name}/client/python";
 
   patches = [ ./use-packaged-server.patch ];
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Python builds for different version (e.g. 3.13 and 3.14) run concurrently
+    # on Darwin with no network isolation, so they'd both bind the hardcoded
+    # test port 4007, which can lead to issues.
+    #
+    # To fix this, we offset the test port by the Python minor version so they
+    # don't conflict and mess with each other.
+    substituteInPlace tests/test_client.py \
+      --replace-fail \
+        'port = 4007' \
+        'port = 4007 + __import__("sys").version_info.minor'
+  '';
+
   build-system = [ poetry-core ];
 
   pythonRelaxDeps = [
diff --git a/pkgs/development/python-modules/trailbase/use-packaged-server.patch b/pkgs/development/python-modules/trailbase/use-packaged-server.patch
index 6fe12376fd8a..b96a5b0f20c3 100644
--- a/pkgs/development/python-modules/trailbase/use-packaged-server.patch
+++ b/pkgs/development/python-modules/trailbase/use-packaged-server.patch
@@ -1,24 +1,26 @@
 --- a/tests/test_client.py
 +++ b/tests/test_client.py
-@@ -37,19 +37,12 @@
-     process: None | subprocess.Popen[bytes]
+@@ -41,17 +41,17 @@ class TrailBaseFixture:
+         cwd = os.getcwd()
+         prefix = ".." if cwd.endswith("python") else "./client"
  
-     def __init__(self) -> None:
--        cwd = os.getcwd()
--        traildepot = "../testfixture" if cwd.endswith("python") else "client/testfixture"
--
 -        logger.info("Building TrailBase")
--        build = subprocess.run(["cargo", "build"])
+-        build = subprocess.run(["python3", f"{prefix}/runner.py", "build"])
 -        assert build.returncode == 0, f"{build.stderr}"
 +        traildepot = os.environ["TRAILBASE_TESTFIXTURE"]
  
          logger.info("Starting TrailBase")
          self.process = subprocess.Popen(
              [
--                "cargo",
--                "run",
--                "--",
+-                "python3",
+-                f"{prefix}/runner.py",
 +                os.environ.get("TRAILBASE_BIN", "trail"),
-                 "--data-dir",
-                 traildepot,
++                "--depot",
++                traildepot,
++                f"--public-url=http://{address}",
                  "run",
+-                f"--port={port}",
++                f"--address={address}",
+                 "--runtime-threads=1",
+             ]
+         )
