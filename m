From: "Jameel Al-Aziz" <jameel@bastion.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-mockery: 3.7.2 -> 3.7.4
Date: Sun, 16 Aug 2026 05:44:31 +0000
Message-ID: <553218.patch.b037ad68bf9d@nixpkgs.nixlore.dev>
In-Reply-To: <553218@nixpkgs.nixlore.dev>
References: <553218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553218/commits/b037ad68bf9df49bbbb8a8120becd66acd5d5706
X-GitHub-Login: jalaziz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream reworked the Taskfile in 3.7.3 to run mockery's own build and tests
with GOWORK=off, because the workspace includes ./tools and raises mockery's
dependencies (notably golang.org/x/tools) to the tools build list. Set GOWORK
in env so the module cache and the build agree, which also means the binary is
built against go.mod alone, as upstream intends. This changes vendorHash beyond
the usual version bump.

gotestsum is now built from the tools module rather than fetched with `go run`,
which needs network access, so keep using the gotestsum from nativeCheckInputs.
For the same reason the e2e scripts can no longer resolve go-task through the
workspace, so point them at the go-task in nativeCheckInputs.

https://github.com/vektra/mockery/releases/tag/v3.7.3
https://github.com/vektra/mockery/releases/tag/v3.7.4

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/go/go-mockery/package.nix | 30 +++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/go-mockery/package.nix b/pkgs/by-name/go/go-mockery/package.nix
index b772637d43e6..7a579be39ef4 100644
--- a/pkgs/by-name/go/go-mockery/package.nix
+++ b/pkgs/by-name/go/go-mockery/package.nix
@@ -10,17 +10,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-mockery";
-  version = "3.7.2";
+  version = "3.7.4";
 
   src = fetchFromGitHub {
     owner = "vektra";
     repo = "mockery";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lPyoWjLaRhE4SpVahJd8T3LsCyfdFMIsuxmWODRoLL0=";
+    hash = "sha256-2KhyuS6k8EyPnEVunAIamGJgePmvDVJqSyN0UlAFyvQ=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-izMi4MqbfKX1PmNMWyCwBOWqiPZfth/ZSzsuEcTN6Pg=";
+  vendorHash = "sha256-ockGzV+nj/O6iRcscmhfx220TqJ8LACER/pOPqs21tY=";
 
   ldflags = [
     "-s"
@@ -28,7 +28,14 @@ buildGoModule (finalAttrs: {
     "-X github.com/vektra/mockery/v${lib.versions.major finalAttrs.version}/internal/logging.SemVer=v${finalAttrs.version}"
   ];
 
-  env.CGO_ENABLED = 0;
+  env = {
+    CGO_ENABLED = 0;
+
+    # go.work pulls ./tools into the workspace, which raises mockery's own
+    # dependencies to the tools build list. Build and test against go.mod
+    # alone, matching what upstream's Taskfile does.
+    GOWORK = "off";
+  };
 
   subPackages = [ "." ];
 
@@ -45,12 +52,25 @@ buildGoModule (finalAttrs: {
   prePatch = ''
     # remove test.ci's dependency on lint since we don't need it and
     # it tries to use remote golangci-lint
+    #
     # remove test.ci's git-state check, which runs `git diff --exit-code`;
     # the source has no .git directory, so the check cannot work here
+    #
+    # use gotestsum from nativeCheckInputs rather than building it from the
+    # tools module, which would need network access
     substituteInPlace Taskfile.yml \
       --replace-fail "deps: [lint]" "" \
       --replace-fail "      - task: git-state" "" \
-      --replace-fail "go run gotest.tools/gotestsum" "gotestsum"
+      --replace-fail "    deps: [tools.gotestsum]" "" \
+      --replace-fail "./tools/gotestsum{{exeExt}}" "gotestsum"
+
+    # the e2e scripts reach go-task through the workspace, which GOWORK=off
+    # rules out; use go-task from nativeCheckInputs instead
+    substituteInPlace \
+      e2e/test_mockery_generation.sh \
+      e2e/test_infinite_mocking.sh \
+      e2e/test_missing_interface/run.sh \
+      --replace-fail "go run github.com/go-task/task/v3/cmd/task" "task"
 
     # patch scripts used in e2e testing
     patchShebangs e2e
