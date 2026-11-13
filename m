From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weblate: patch for gitpython 3.1.60
Date: Fri, 13 Nov 2026 15:50:34 +0000
Message-ID: <587734.patch.4ac34c9d0aba@nixpkgs.nixlore.dev>
In-Reply-To: <587734@nixpkgs.nixlore.dev>
References: <587734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587734/commits/4ac34c9d0aba01b54f8ce8563a558dbfa8915635
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That update in https://github.com/NixOS/nixpkgs/pull/568030 broke weblate tests.
---
 pkgs/by-name/we/weblate/gitpython.patch | 47 +++++++++++++++++++++++++
 pkgs/by-name/we/weblate/package.nix     |  3 ++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/we/weblate/gitpython.patch

diff --git a/pkgs/by-name/we/weblate/gitpython.patch b/pkgs/by-name/we/weblate/gitpython.patch
new file mode 100644
index 000000000000..06f6ae82b8ea
--- /dev/null
+++ b/pkgs/by-name/we/weblate/gitpython.patch
@@ -0,0 +1,47 @@
+commit 6bc99067200e9f449f4996e8cd7251b8209c8d96
+Author: Michal Čihař <michal@cihar.com>
+Date:   Wed Aug 26 20:30:33 2026 +0200
+
+    fix: avoid qouting config values
+    
+    GitPython now does this properly.
+    
+    (cherry picked from commit 1e0eacdacc4f3293af42f326f0f5357087022e06)
+
+diff --git a/weblate/vcs/git.py b/weblate/vcs/git.py
+index 2924a0e8011..0a5e037d0d5 100644
+--- a/weblate/vcs/git.py
++++ b/weblate/vcs/git.py
+@@ -659,10 +659,7 @@ class GitRepository(Repository):
+                 'remote "origin"',
+                 "fetch",
+                 (
+-                    dumps(
+-                        f"+refs/heads/{branch}:refs/remotes/origin/{branch}",
+-                        ensure_ascii=False,
+-                    )
++                    f"+refs/heads/{branch}:refs/remotes/origin/{branch}"
+                     if fast
+                     else "+refs/heads/*:refs/remotes/origin/*"
+                 ),
+@@ -674,7 +671,7 @@ class GitRepository(Repository):
+             (
+                 f"branch {escaped_branch}",
+                 "merge",
+-                dumps(f"refs/heads/{branch}", ensure_ascii=False),
++                f"refs/heads/{branch}",
+             ),
+             *self.get_remote_configure(pull_url, push_url, branch, fast),
+         )
+@@ -920,10 +917,7 @@ class GitWithGerritRepository(GitRepository):
+ 
+     def get_gerrit_fetch_refspec(self, branch: str) -> str:
+         branch = self.validate_branch_name(branch)
+-        return dumps(
+-            f"+refs/heads/{branch}:refs/remotes/gerrit/{branch}",
+-            ensure_ascii=False,
+-        )
++        return f"+refs/heads/{branch}:refs/remotes/gerrit/{branch}"
+ 
+     def configure_gerrit_target_branch(self, branch: str) -> None:
+         self.config_update(
diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 2d1484c5919a..d937bd140c59 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -73,6 +73,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
       hash = "sha256-MDzU6cp2SXQU+iS3/wxaPH01fbgRy1DXMMuLfpJn4y0=";
       excludes = [ "docs/changes.rst" ];
     })
+    # GitPython 3.1.60 broke the Weblate tests.
+    # So we use a manual cherry-pick of https://github.com/WeblateOrg/weblate/commit/1e0eacdacc4f3293af42f326f0f5357087022e06
+    ./gitpython.patch
   ];
 
   postPatch = ''
