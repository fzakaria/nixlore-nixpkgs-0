From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo-runner: 11.3.1 -> 12.1.2
Date: Sat, 06 Dec 2025 23:59:22 +0000
Message-ID: <468571.patch.cf09892fb84e@nixpkgs.nixlore.dev>
In-Reply-To: <468571@nixpkgs.nixlore.dev>
References: <468571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468571/commits/cf09892fb84ebe63a63c5c6a29ebc0dbc8e59ebb
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://code.forgejo.org/forgejo/runner/releases/tag/v12.1.2
changelog: https://code.forgejo.org/forgejo/runner/releases/tag/v12.1.1
changelog: https://code.forgejo.org/forgejo/runner/releases/tag/v12.1.0
changelog: https://code.forgejo.org/forgejo/runner/releases/tag/v12.0.1
changelog: https://code.forgejo.org/forgejo/runner/releases/tag/v12.0.0
---
 pkgs/by-name/fo/forgejo-runner/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
index 121c3ece070d..2362f85f9e29 100644
--- a/pkgs/by-name/fo/forgejo-runner/package.nix
+++ b/pkgs/by-name/fo/forgejo-runner/package.nix
@@ -6,6 +6,7 @@
   nixosTests,
   versionCheckHook,
   nix-update-script,
+  git,
 }:
 
 let
@@ -28,8 +29,11 @@ let
 
     # Reaches out to different websites
     "TestFindGitRemoteURL"
+    "TestFindGitRevision"
     "TestGitFindRef"
+    "TestFindGitRefOnClone"
     "TestGitCloneExecutor"
+    "TestClone"
     "TestCloneIfRequired"
     "TestActionCache"
     "TestRunContext_GetGitHubContext"
@@ -42,17 +46,17 @@ let
 in
 buildGoModule rec {
   pname = "forgejo-runner";
-  version = "11.3.1";
+  version = "12.1.2";
 
   src = fetchFromGitea {
     domain = "code.forgejo.org";
     owner = "forgejo";
     repo = "runner";
     rev = "v${version}";
-    hash = "sha256-jvHnTCkRvYaejeCiPpr18ldEmxcAkrEIaOLVVBY11eg=";
+    hash = "sha256-/l+9STHArGuvDKpWFnHFUuW5Xz36lbFw6xIz8t7Agk0=";
   };
 
-  vendorHash = "sha256-7Ybh5qzkqT3CvGtRXiPkc5ShTYGlyvckTxg4EFagM/c=";
+  vendorHash = "sha256-ReGxoPvW4G6DbFfR2OeeT3tupZkpLpX80zK824oeyVg=";
 
   # See upstream Makefile
   # https://code.forgejo.org/forgejo/runner/src/branch/main/Makefile
@@ -64,13 +68,15 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X code.forgejo.org/forgejo/runner/v11/internal/pkg/ver.version=${src.rev}"
+    "-X code.forgejo.org/forgejo/runner/v12/internal/pkg/ver.version=${src.rev}"
   ];
 
   checkFlags = [
     "-skip ${lib.concatStringsSep "|" disabledTests}"
   ];
 
+  propagatedBuildInputs = [ git ];
+
   postInstall = ''
     # fix up go-specific executable naming derived from package name, upstream
     # also calls it `forgejo-runner`
