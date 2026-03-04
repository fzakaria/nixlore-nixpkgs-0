From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildkite-cli: 3.13.0 -> 3.31.1
Date: Wed, 04 Mar 2026 15:36:04 +0000
Message-ID: <496591.patch.4b2f6139189c@nixpkgs.nixlore.dev>
In-Reply-To: <496591@nixpkgs.nixlore.dev>
References: <496591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496591/commits/4b2f6139189c30d5eb8e8336f011c488a46de307
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/buildkite/cli/compare/v3.13.0...v3.31.1
---
 pkgs/by-name/bu/buildkite-cli/package.nix | 58 ++++++++++++++++++-----
 1 file changed, 45 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/bu/buildkite-cli/package.nix b/pkgs/by-name/bu/buildkite-cli/package.nix
index 2f9e1b211616..a40e6b9928d5 100644
--- a/pkgs/by-name/bu/buildkite-cli/package.nix
+++ b/pkgs/by-name/bu/buildkite-cli/package.nix
@@ -1,39 +1,71 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "buildkite-cli";
-  version = "3.13.0";
+  version = "3.31.1";
 
   src = fetchFromGitHub {
     owner = "buildkite";
     repo = "cli";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-SX80Hw9iaYvdrprI/Y1lYXTaKeGTkeVIBk2UujB//cs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rWJU29v+3neb1d0Hdajxbq4v/QLE22sqjWeDaonIjdo=";
   };
 
-  vendorHash = "sha256-9doJSApHYYU9GrXi++WIqtUP743mZeRUCuy2xqO/kGo=";
+  vendorHash = "sha256-pYdo9jAJldAwGmWup27BDZ9Wd9BpK6ILTXioAGWOERo=";
 
-  doCheck = false;
+  ldflags = [
+    "-s"
+    "-X github.com/buildkite/cli/v3/cmd/version.Version=${finalAttrs.version}"
+  ];
 
-  postPatch = ''
-    patchShebangs .buildkite/steps/{lint,run-local}.sh
-  '';
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
 
-  subPackages = [ "cmd/bk" ];
+  checkFlags =
+    let
+      skippedTests = [
+        # Require internet access
+        "TestConversionAPIEndpoint"
 
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.VERSION=${finalAttrs.version}"
+        # Requires a git repository (which is removed by nix after fetching the source)
+        "TestResolvePipelinesFromPath"
+      ]
+      ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+        # Expected timeout error but got none
+        "TestPollJobStatus"
+        "TestPollJobStatusTimeout"
+      ];
+    in
+    [
+      "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$"
+    ];
+
+  __darwinAllowLocalNetworking = true;
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/bk
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
   ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Command line interface for Buildkite";
     homepage = "https://github.com/buildkite/cli";
+    changelog = "https://github.com/buildkite/cli/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ groodt ];
     mainProgram = "bk";
