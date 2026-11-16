From: "Aaron Paterson" <apaterson@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-runner: fix build on aarch64
Date: Mon, 16 Nov 2026 15:06:03 +0000
Message-ID: <589055.patch.717b7a7e0e68@nixpkgs.nixlore.dev>
In-Reply-To: <589055@nixpkgs.nixlore.dev>
References: <589055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589055/commits/717b7a7e0e68b2802104edfd580e934a8ab28d8c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On platforms other than x86_64 the package removed
executors/kubernetes/kubernetes_test.go and overwrites_test.go, whose
tests expected x86_64. Since the update to 19.5.2, steps_pod_test.go and
suspend_test.go call helpers defined in kubernetes_test.go, so the
package's tests no longer compile there and the build fails on
aarch64-linux and aarch64-darwin:

    executors/kubernetes/steps_pod_test.go:487:17: undefined: mustCreateResourceList
    executors/kubernetes/suspend_test.go:85:9: undefined: newTestExecutorWithKubeClient
    executors/kubernetes/suspend_test.go:184:35: undefined: hasDelete

With both files kept, one subtest fails on aarch64-darwin: TestPrepare's
"autoset helper arch and os on non windows does not need windows kernel
version" expects the x86_64 helper image, while autoset picks the build
platform's architecture. Keep the files and skip that subtest on
platforms other than x86_64.

Assisted-by: multiple tools and models
(cherry picked from commit 3222f0d72436097a625761785e66a12b039ba44f)
---
 pkgs/by-name/gi/gitlab-runner/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
index 9dba84a426c7..f90b95675454 100644
--- a/pkgs/by-name/gi/gitlab-runner/package.nix
+++ b/pkgs/by-name/gi/gitlab-runner/package.nix
@@ -49,13 +49,6 @@ buildGoModule (finalAttrs: {
     # Try dropping it on next major version bump
     rm executors/kubernetes/internal/watchers/pod_test.go
   ''
-  + lib.optionalString (!stdenv.buildPlatform.isx86_64) ''
-    # Kubernetes tests actually work fine inside the network sandbox (they don't
-    # expect real Kubernetes), but they fail on aarch64-linux because their
-    # mocks expect x86_64
-    rm executors/kubernetes/kubernetes_test.go
-    rm executors/kubernetes/overwrites_test.go
-  ''
   + lib.optionalString stdenv.buildPlatform.isDarwin ''
     # Darwin's sandbox blocks sendfile(2) during local HTTP PUT uploads
     substituteInPlace commands/helpers/cache_archiver_test.go \
@@ -100,6 +93,12 @@ buildGoModule (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  # Expects the x86_64 helper image on every platform, while autoset picks the
+  # build platform's architecture
+  checkFlags = lib.optionals (!stdenv.buildPlatform.isx86_64) [
+    "-skip=^TestPrepare/autoset_helper_arch_and_os_on_non_windows_does_not_need_windows_kernel_version$"
+  ];
+
   preCheck = ''
     # Make the tests pass outside of GitLab CI
     export CI=0
