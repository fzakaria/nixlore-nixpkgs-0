From: "Daniel Trnka" <daniel.trnka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gitlab-runner: 19.2.1 -> 19.5.2
Date: Mon, 02 Nov 2026 09:45:17 +0000
Message-ID: <582160.patch.53b136056e2e@nixpkgs.nixlore.dev>
In-Reply-To: <582160@nixpkgs.nixlore.dev>
References: <582160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582160/commits/53b136056e2ec40c61584384277c5058405b6078
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bdf1d26c9fae397f018ebbd068f348dc4cae644d)
---
 .../gi/gitlab-runner/fix-shell-path.patch     |  4 ++--
 pkgs/by-name/gi/gitlab-runner/package.nix     | 20 +++++++++++--------
 .../gi/gitlab-runner/remove-bash-test.patch   | 14 ++-----------
 3 files changed, 16 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-runner/fix-shell-path.patch b/pkgs/by-name/gi/gitlab-runner/fix-shell-path.patch
index b70b95e7be0b..52ce670efd2d 100644
--- a/pkgs/by-name/gi/gitlab-runner/fix-shell-path.patch
+++ b/pkgs/by-name/gi/gitlab-runner/fix-shell-path.patch
@@ -10,8 +10,8 @@ index 18d608445..f158ffc0b 100644
  	"path"
  	"runtime"
  	"strconv"
-@@ -307,7 +308,11 @@ func (b *BashShell) GetConfiguration(info common.ShellScriptInfo) (*common.Shell
-
+@@ -519,7 +519,11 @@ func (b *BashShell) GetConfiguration(info common.ShellScriptInfo) (*common.Shell
+ 
  	script.Command = "su"
  	if runtime.GOOS == OSLinux {
 -		script.Arguments = []string{"-s", "/bin/" + b.Shell, info.User, "-c", script.CmdLine}
diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
index b02c26158fe9..57c219f21331 100644
--- a/pkgs/by-name/gi/gitlab-runner/package.nix
+++ b/pkgs/by-name/gi/gitlab-runner/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-runner";
-  version = "19.2.1";
+  version = "19.5.2";
 
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-runner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xPheMOKnRjt8+uoFTpV/ENe6NdyT9JZJZEmvbFdKcpA=";
+    hash = "sha256-4iBgXjvt0ZfyJdElv/kcItcdij8SjDhWkOk+PSjxWko=";
   };
 
-  vendorHash = "sha256-kznAIKiJUZUkoNQSsnl6pj4SZspErccc6rmGwuc7iKo=";
+  vendorHash = "sha256-Op1yK76t/v6zNn0D7hAf8QDdRPK0VcQP0Voy8Zt8J7c=";
 
   # For patchShebangs
   buildInputs = [ bash ];
@@ -44,10 +44,14 @@ buildGoModule (finalAttrs: {
     rm common/build_test.go
     rm executors/custom/custom_test.go
 
-    # Timing-dependent test causes spurious failures on Hydra.
-    # Might be fixed upstream in this MR: https://gitlab.com/gitlab-org/gitlab-runner/-/merge_requests/6623
-    # Try dropping it on next major version bump
-    rm executors/kubernetes/internal/watchers/pod_test.go
+    # Needs DNS
+    rm commands/helpers/probe_url_test.go
+
+    # Use bash from PATH instead of absolute paths
+    substituteInPlace executors/kubernetes/kubernetes_test.go \
+      --replace-fail \
+        '[]byte(shells.BashDetectShellScript)' \
+        '[]byte("exec bash \"$@\"\n")'
   ''
   + lib.optionalString stdenv.buildPlatform.isDarwin ''
     # Darwin's sandbox blocks sendfile(2) during local HTTP PUT uploads
@@ -66,7 +70,7 @@ buildGoModule (finalAttrs: {
   '';
 
   postPatch = ''
-    patchShebangs --build helpers/docker/auth/testdata/docker-credential-bin.sh
+    patchShebangs --build helpers/docker/auth/testdata/
   '';
 
   excludedPackages = [
diff --git a/pkgs/by-name/gi/gitlab-runner/remove-bash-test.patch b/pkgs/by-name/gi/gitlab-runner/remove-bash-test.patch
index b4f349207ac9..325ffe0c0328 100644
--- a/pkgs/by-name/gi/gitlab-runner/remove-bash-test.patch
+++ b/pkgs/by-name/gi/gitlab-runner/remove-bash-test.patch
@@ -1,16 +1,6 @@
 diff --git a/shells/bash_test.go b/shells/bash_test.go
-index ff4734ede..dd68bb7f0 100644
---- a/shells/bash_test.go
-+++ b/shells/bash_test.go
-@@ -4,7 +4,6 @@ package shells
- 
- import (
- 	"path"
--	"runtime"
- 	"testing"
- 
- 	"github.com/stretchr/testify/assert"
-@@ -78,65 +77,6 @@ func TestBash_CheckForErrors(t *testing.T) {
+index 7c35616..5e761a1 100644
+@@ -123,65 +122,6 @@ func TestBash_CheckForErrors(t *testing.T) {
  	}
  }
  
