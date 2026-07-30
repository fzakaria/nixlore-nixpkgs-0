From: "Jameel Al-Aziz" <jameel@bastion.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-mockery: 3.5.5 -> 3.7.2
Date: Thu, 30 Jul 2026 05:27:14 +0000
Message-ID: <547305.patch.bfffcfba70d9@nixpkgs.nixlore.dev>
In-Reply-To: <547305@nixpkgs.nixlore.dev>
References: <547305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547305/commits/bfffcfba70d9f306290ced433af62f0150865f32
X-GitHub-Login: jalaziz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream added a git-state task to test.ci that runs `git diff --exit-code`.
fetchFromGitHub sources have no .git directory, so the check cannot work in
the sandbox; remove it in prePatch alongside the existing lint removal.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/go/go-mockery/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-mockery/package.nix b/pkgs/by-name/go/go-mockery/package.nix
index 7cad1976b419..af01bb79e0a5 100644
--- a/pkgs/by-name/go/go-mockery/package.nix
+++ b/pkgs/by-name/go/go-mockery/package.nix
@@ -10,17 +10,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-mockery";
-  version = "3.5.5";
+  version = "3.7.2";
 
   src = fetchFromGitHub {
     owner = "vektra";
     repo = "mockery";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-paoI7KkpLbpQyEwS/oW8Ck9KiJRTUxzFzihsnFyhrCw=";
+    hash = "sha256-lPyoWjLaRhE4SpVahJd8T3LsCyfdFMIsuxmWODRoLL0=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-YOhlytIMgMHwj2BM/6vOeheyQd4nUuDWpkwLdCqru8c=";
+  vendorHash = "sha256-izMi4MqbfKX1PmNMWyCwBOWqiPZfth/ZSzsuEcTN6Pg=";
 
   ldflags = [
     "-s"
@@ -41,8 +41,11 @@ buildGoModule (finalAttrs: {
   prePatch = ''
     # remove test.ci's dependency on lint since we don't need it and
     # it tries to use remote golangci-lint
+    # remove test.ci's git-state check, which runs `git diff --exit-code`;
+    # the source has no .git directory, so the check cannot work here
     substituteInPlace Taskfile.yml \
       --replace-fail "deps: [lint]" "" \
+      --replace-fail "      - task: git-state" "" \
       --replace-fail "go run gotest.tools/gotestsum" "gotestsum"
 
     # patch scripts used in e2e testing
