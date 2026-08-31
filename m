From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo-runner: 12.13.2 -> 13.1.0
Date: Mon, 31 Aug 2026 22:10:19 +0000
Message-ID: <558597.patch.fc5626ecbbc4@nixpkgs.nixlore.dev>
In-Reply-To: <558597@nixpkgs.nixlore.dev>
References: <558597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558597/commits/fc5626ecbbc4db4aa69c37f54989017b8ffd35cd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://code.forgejo.org/forgejo/runner/releases/tag/v13.0.0
https://code.forgejo.org/forgejo/runner/releases/tag/v13.1.0

https://forgejo.org/2026-08-runner-release-v13/
(cherry picked from commit e1152303697a5be707dd8e8828014520b008fecd)
---
 pkgs/by-name/fo/forgejo-runner/package.nix | 68 +++++++++-------------
 1 file changed, 28 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
index 9b044e3a3324..3c0d5bf337ff 100644
--- a/pkgs/by-name/fo/forgejo-runner/package.nix
+++ b/pkgs/by-name/fo/forgejo-runner/package.nix
@@ -8,64 +8,36 @@
   nix-update-script,
   gitMinimal,
   makeWrapper,
+  writableTmpDirAsHomeHook,
 }:
 
 let
-  # tests which assume network access in some form
   disabledTests = [
-    "Test_runCreateRunnerFile"
-    "Test_ping"
-
-    # The following tests were introduced in 9.x with the inclusion of act
-    # the pkgs/by-name/ac/act/package.nix just sets doCheck = false;
-
-    # Requires running Docker daemon
-    "TestDocker"
-    "TestJobExecutor"
-    "TestRunContext_PrepareJobContainer/Overlapping"
-    "TestRunExec"
-    "TestRunner"
-    "Test_validateCmd"
-
-    # Docker network request for image
-    "TestImageExistsLocally"
-    "TestStepDockerMain"
-
-    # Reaches out to different websites
-    "TestFindGitRemoteURL"
-    "TestGitFindRef"
-    "TestClone"
-    "TestCloneIfRequired"
-    "TestActionCache"
-    "TestRunContext_GetGitHubContext"
-    "TestSetJobResult_SkipsBannerInChildReusableWorkflow"
-
-    # These tests rely on outbound IP address
+    # requires network
     "TestHandler"
-    "TestHandler_gcCache"
-
-    # Timeouts
-    "TestRunJob_WithConnectionFromCommandOptions"
+    "TestClone"
+    "TestRunner_ReusableWorkflowGitHubInstance"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Uses docker-specific options, unsupported on Darwin
-    "TestMergeJobOptions"
+    # listen tcp 127.0.0.1:0: bind: operation not permitted
+    "TestNewClient"
+    # httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
     "TestNewEndpointHonoursTLSEnv"
   ];
 in
 buildGoModule (finalAttrs: {
   pname = "forgejo-runner";
-  version = "12.13.2";
+  version = "13.1.0";
 
   src = fetchFromGitea {
     domain = "code.forgejo.org";
     owner = "forgejo";
     repo = "runner";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6i87t8LXYYXyQ8UzyUiEOvQ+9wuRz4xeUBivk0VJ0S4=";
+    hash = "sha256-0LVia4B9n2zuuHDGFnBVM1mrbI7XBhMfy25kRSN5/WQ=";
   };
 
-  vendorHash = "sha256-du7fXehcxZ70Lsr5VCkz646G0Us/XwM4Sl98HXimoao=";
+  vendorHash = "sha256-2QwltVOR6MJO8rLNgktN1ulvP0YrnqQorNnfJXzRmJs=";
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -79,13 +51,26 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
-    "-X code.forgejo.org/forgejo/runner/v12/internal/pkg/ver.version=${finalAttrs.src.rev}"
+    "-X code.forgejo.org/forgejo/runner/v13/internal/pkg/ver.version=${finalAttrs.src.rev}"
   ];
 
   checkFlags = [
     "-skip ${lib.concatStringsSep "|" disabledTests}"
   ];
 
+  # Upstream offers '-args -features "-"' as go test flag to skip tests that require either lxc or docker.
+  # Unfortunately, we cannot use this without patching buildGoModule, as -args passes the remainder of the
+  # command line to the test binary, and checkFlags are templated between go test and $dir, causing $dir (e.g.
+  # ./...) to be discarded, which in turn causes all tests to be skipped.
+  # TODO: Make our buildGoModule (go/module.nix) template $dir before checkFlags to allow use of -arg
+  # https://code.forgejo.org/forgejo/runner/pulls/1591
+  # https://pkg.go.dev/cmd/go/internal/test#:~:text=%2Dargs
+  preCheck = ''
+    substituteInPlace testutils/test_main.go \
+      --replace-fail 'TestFeatureDocker: {},' '// TestFeatureDocker: {},' \
+      --replace-fail 'TestFeatureLXC:    {},' '// TestFeatureLXC:    {},'
+  '';
+
   postInstall = ''
     # Fix up go-specific executable naming derived from package name, upstream
     # also calls it `forgejo-runner`
@@ -98,7 +83,10 @@ buildGoModule (finalAttrs: {
     ln -s $out/bin/forgejo-runner $out/bin/act_runner
   '';
 
-  nativeCheckInputs = [ gitMinimal ];
+  nativeCheckInputs = [
+    gitMinimal
+    writableTmpDirAsHomeHook
+  ];
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
