From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-runner: 18.9.0 -> 18.10.1
Date: Tue, 14 Apr 2026 18:13:52 +0000
Message-ID: <510047.patch.a35306aa91b2@nixpkgs.nixlore.dev>
In-Reply-To: <510047@nixpkgs.nixlore.dev>
References: <510047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510047/commits/a35306aa91b2cd39aa42a54d5b3f8211fb709dca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/gitlab-org/gitlab-runner/blob/v18.10.1/CHANGELOG.md
(cherry picked from commit 615cd0bd536f43d981785f27caa9922654d4ccf5)
---
 pkgs/by-name/gi/gitlab-runner/package.nix            |  6 +++---
 pkgs/by-name/gi/gitlab-runner/remove-bash-test.patch | 10 +++-------
 2 files changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
index dc0170c396cc..edf70a8cceb6 100644
--- a/pkgs/by-name/gi/gitlab-runner/package.nix
+++ b/pkgs/by-name/gi/gitlab-runner/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-runner";
-  version = "18.9.0";
+  version = "18.10.1";
 
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-runner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U13SouwEfCVy5M8fv6rkCX0F+ecVYdsocvAdt3yxPJA=";
+    hash = "sha256-qwEzcZuyPqjuGDxNKCHc6AfBgS+Pp/PV1tK/qfofwtA=";
   };
 
-  vendorHash = "sha256-Ak1Q8FnTD8LKcN9xRc1gpcnUiambGC3CJP84cwQqTtM=";
+  vendorHash = "sha256-iO5xZAdQPmUpgUGe5CjMHOfzWVXT+eukJ/zLw5BE0NE=";
 
   # For patchShebangs
   buildInputs = [ bash ];
diff --git a/pkgs/by-name/gi/gitlab-runner/remove-bash-test.patch b/pkgs/by-name/gi/gitlab-runner/remove-bash-test.patch
index 0365002efec9..b4f349207ac9 100644
--- a/pkgs/by-name/gi/gitlab-runner/remove-bash-test.patch
+++ b/pkgs/by-name/gi/gitlab-runner/remove-bash-test.patch
@@ -1,8 +1,8 @@
 diff --git a/shells/bash_test.go b/shells/bash_test.go
-index bbbe949f4..955992d3f 100644
+index ff4734ede..dd68bb7f0 100644
 --- a/shells/bash_test.go
 +++ b/shells/bash_test.go
-@@ -4,11 +4,9 @@ package shells
+@@ -4,7 +4,6 @@ package shells
  
  import (
  	"path"
@@ -10,11 +10,7 @@ index bbbe949f4..955992d3f 100644
  	"testing"
  
  	"github.com/stretchr/testify/assert"
--	"github.com/stretchr/testify/require"
- 
- 	"gitlab.com/gitlab-org/gitlab-runner/common"
- 	"gitlab.com/gitlab-org/gitlab-runner/common/spec"
-@@ -78,65 +76,6 @@ func TestBash_CheckForErrors(t *testing.T) {
+@@ -78,65 +77,6 @@ func TestBash_CheckForErrors(t *testing.T) {
  	}
  }
  
