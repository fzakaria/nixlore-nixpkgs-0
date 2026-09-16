From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.wandb: 0.27.0 -> 0.27.1
Date: Wed, 16 Sep 2026 21:41:48 +0000
Message-ID: <564033.patch.30f478890c12@nixpkgs.nixlore.dev>
In-Reply-To: <564033@nixpkgs.nixlore.dev>
References: <564033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564033/commits/30f478890c12163a7141246a1945ff45d41ac24a
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wandb/wandb/compare/v0.27.0...v0.27.1

Changelog: https://github.com/wandb/wandb/raw/0.27.1/CHANGELOG.md
(cherry picked from commit b87db8cc44f38b7173661350c274257667dcf136)
---
 .../python-modules/wandb/default.nix          |  8 ++++---
 .../wandb/hardcode-git-path.patch             | 21 ++++---------------
 2 files changed, 9 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 5882f46164d6..e48cfc7dcd74 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -52,6 +52,7 @@
   jsonschema,
   kubernetes,
   kubernetes-asyncio,
+  looptime,
   matplotlib,
   moviepy,
   pandas,
@@ -76,12 +77,12 @@
 }:
 
 let
-  version = "0.27.0";
+  version = "0.27.1";
   src = fetchFromGitHub {
     owner = "wandb";
     repo = "wandb";
     tag = "v${version}";
-    hash = "sha256-A/tEyY47BDgahOhQWlmeF2koEDpIsV9QVoYMIBEbKqA=";
+    hash = "sha256-gaZUp4yOnajEyJ5pXXOMCPk7uQ5GEGPrrKMgC6NxIAY=";
   };
 
   wandb-xpu = rustPlatform.buildRustPackage {
@@ -143,7 +144,7 @@ let
       ''
         substituteInPlace go.mod \
           --replace-fail \
-            "go 1.26.3" \
+            "go 1.26.4" \
             "go 1.26.2"
       ''
       # hardcode the `wandb-xpu` binary path.
@@ -269,6 +270,7 @@ buildPythonPackage (finalAttrs: {
     jsonschema
     kubernetes
     kubernetes-asyncio
+    looptime
     matplotlib
     moviepy
     pandas
diff --git a/pkgs/development/python-modules/wandb/hardcode-git-path.patch b/pkgs/development/python-modules/wandb/hardcode-git-path.patch
index 9ebfb4d21ea0..8d37ac1ceaeb 100644
--- a/pkgs/development/python-modules/wandb/hardcode-git-path.patch
+++ b/pkgs/development/python-modules/wandb/hardcode-git-path.patch
@@ -1,8 +1,8 @@
 diff --git a/wandb/cli/cli.py b/wandb/cli/cli.py
-index a87b17c96..21c851992 100644
+index 2623a3d75..ea78e52b8 100644
 --- a/wandb/cli/cli.py
 +++ b/wandb/cli/cli.py
-@@ -2672,7 +2672,7 @@ def restore(ctx, run, no_git, branch, project, entity):
+@@ -3264,7 +3264,7 @@ def restore(ctx, run, no_git, branch, project, entity):
      commit, json_config, patch_content, metadata = api.run_config(
          project, run=run, entity=entity
      )
@@ -11,7 +11,7 @@ index a87b17c96..21c851992 100644
      image = metadata.get("docker")
      restore_message = f"""`wandb restore` needs to be run from the same git repository as the original run.
  Run `git clone {repo}` and restore from there or pass the --no-git flag."""
-@@ -2691,7 +2691,7 @@ Run `git clone {repo}` and restore from there or pass the --no-git flag."""
+@@ -3283,7 +3283,7 @@ Run `git clone {repo}` and restore from there or pass the --no-git flag."""
  
      if commit and git.enabled:
          wandb.termlog(f"Fetching origin and finding commit: {commit}")
@@ -20,7 +20,7 @@ index a87b17c96..21c851992 100644
          try:
              git.repo.commit(commit)
          except ValueError:
-@@ -2744,7 +2744,7 @@ Run `git clone {repo}` and restore from there or pass the --no-git flag."""
+@@ -3336,7 +3336,7 @@ Run `git clone {repo}` and restore from there or pass the --no-git flag."""
              # --reject is necessary or else this fails any time a binary file
              # occurs in the diff
              exit_code = subprocess.call(
@@ -29,16 +29,3 @@ index a87b17c96..21c851992 100644
              )
              if exit_code == 0:
                  wandb.termlog("Applied patch")
-diff --git a/wandb/vendor/promise-2.3.0/wandb_promise/pyutils/version.py b/wandb/vendor/promise-2.3.0/wandb_promise/pyutils/version.py
-index 47d439145..16118feb0 100644
---- a/wandb/vendor/promise-2.3.0/wandb_promise/pyutils/version.py
-+++ b/wandb/vendor/promise-2.3.0/wandb_promise/pyutils/version.py
-@@ -69,7 +69,7 @@ def get_git_changeset():
-     repo_dir = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
-     try:
-         git_log = subprocess.Popen(
--            "git log --pretty=format:%ct --quiet -1 HEAD",
-+            "@git@ log --pretty=format:%ct --quiet -1 HEAD",
-             stdout=subprocess.PIPE,
-             stderr=subprocess.PIPE,
-             shell=True,
