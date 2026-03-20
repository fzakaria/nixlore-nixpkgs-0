From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hg-git: fix build failure
Date: Fri, 20 Mar 2026 01:57:44 +0000
Message-ID: <501498.patch.bd142e398734@nixpkgs.nixlore.dev>
In-Reply-To: <501498@nixpkgs.nixlore.dev>
References: <501498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501498/commits/bd142e398734a82ad1c52829438410537809a29a
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the dulwich version we are using is ahead of the one used upstream by hg-git.
the build was failing because it could not import 'ANNOTATED_TAG_SUFFIX' from
'dulwich.refs'.

- dulwich renamed `ANNOTATED_TAG_SUFFIX` to `PEELED_TAG_SUFFIX` in [2ef900fa](https://github.com/jelmer/dulwich/commit/2ef900fa)
- dulwich moved `PEELED_TAG_SUFFIX` to `dulwich.protocol` in [abdb24e2](https://github.com/jelmer/dulwich/commit/abdb24e2)
---
 .../python-modules/hg-git/default.nix         |  5 ++
 ...dulwich_ANNOTATED_TAG_SUFFIX_renamed.patch | 64 +++++++++++++++++++
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/hg-git/dulwich_ANNOTATED_TAG_SUFFIX_renamed.patch

diff --git a/pkgs/development/python-modules/hg-git/default.nix b/pkgs/development/python-modules/hg-git/default.nix
index bb746983db45..53a6d7f19c0f 100644
--- a/pkgs/development/python-modules/hg-git/default.nix
+++ b/pkgs/development/python-modules/hg-git/default.nix
@@ -29,6 +29,11 @@ buildPythonPackage rec {
     mercurial
   ];
 
+  # the dulwich version we are using is ahead of the one used upstream by hg-git.
+  # the build was failing because it could not import 'ANNOTATED_TAG_SUFFIX' from
+  # 'dulwich.refs'.
+  patches = [ ./dulwich_ANNOTATED_TAG_SUFFIX_renamed.patch ];
+
   pythonRelaxDeps = [ "dulwich" ];
 
   pythonImportsCheck = [ "hggit" ];
diff --git a/pkgs/development/python-modules/hg-git/dulwich_ANNOTATED_TAG_SUFFIX_renamed.patch b/pkgs/development/python-modules/hg-git/dulwich_ANNOTATED_TAG_SUFFIX_renamed.patch
new file mode 100644
index 000000000000..57c5f3e9f428
--- /dev/null
+++ b/pkgs/development/python-modules/hg-git/dulwich_ANNOTATED_TAG_SUFFIX_renamed.patch
@@ -0,0 +1,64 @@
+diff -r 1c168e428a22 hggit/git2hg.py
+--- a/hggit/git2hg.py	Mon Nov 18 20:33:10 2024 +0100
++++ b/hggit/git2hg.py	Fri Mar 20 01:49:29 2026 +0000
+@@ -5,8 +5,8 @@
+ 
+ from dulwich import config as dul_config
+ from dulwich.objects import Commit, Tag
++from dulwich.protocol import PEELED_TAG_SUFFIX
+ from dulwich.refs import (
+-    ANNOTATED_TAG_SUFFIX,
+     LOCAL_BRANCH_PREFIX,
+     LOCAL_TAG_PREFIX,
+ )
+@@ -306,7 +306,7 @@
+                     raise error.RepoLookupError(msg)
+     else:
+         for ref, sha in refs.items():
+-            if not ref.endswith(ANNOTATED_TAG_SUFFIX) and (
++            if not ref.endswith(PEELED_TAG_SUFFIX) and (
+                 ref.startswith(LOCAL_BRANCH_PREFIX)
+                 or ref.startswith(LOCAL_TAG_PREFIX)
+                 or ref == b'HEAD'
+diff -r 1c168e428a22 hggit/git_handler.py
+--- a/hggit/git_handler.py	Mon Nov 18 20:33:10 2024 +0100
++++ b/hggit/git_handler.py	Fri Mar 20 01:49:29 2026 +0000
+@@ -9,8 +9,8 @@
+ from dulwich.errors import HangupException, GitProtocolError, ApplyDeltaError
+ from dulwich.objects import Blob, Commit, Tag, Tree, parse_timezone
+ from dulwich.pack import apply_delta
++from dulwich.protocol import PEELED_TAG_SUFFIX
+ from dulwich.refs import (
+-    ANNOTATED_TAG_SUFFIX,
+     LOCAL_BRANCH_PREFIX,
+     LOCAL_TAG_PREFIX,
+ )
+@@ -1638,8 +1638,8 @@
+             # pull tags pointing to known revisions, including
+             # annotated tags
+             for ref, sha in refs.items():
+-                if ref.endswith(ANNOTATED_TAG_SUFFIX) and sha in self._map_git:
+-                    actual_ref = ref[: -len(ANNOTATED_TAG_SUFFIX)]
++                if ref.endswith(PEELED_TAG_SUFFIX) and sha in self._map_git:
++                    actual_ref = ref[: -len(PEELED_TAG_SUFFIX)]
+                     filteredrefs.setdefault(actual_ref, refs[actual_ref])
+ 
+             return [x for x in filteredrefs.values() if x not in self.git]
+@@ -1855,7 +1855,7 @@
+         repotags = self.repo.tags()
+         new_refs = {}
+         for k in refs:
+-            if k.endswith(ANNOTATED_TAG_SUFFIX) or not k.startswith(
++            if k.endswith(PEELED_TAG_SUFFIX) or not k.startswith(
+                 LOCAL_TAG_PREFIX
+             ):
+                 continue
+@@ -2036,7 +2036,7 @@
+ 
+         for ref_name, sha in refs.items():
+             if (
+-                ref_name.endswith(ANNOTATED_TAG_SUFFIX)
++                ref_name.endswith(PEELED_TAG_SUFFIX)
+                 or sha not in self.git.object_store
+             ):
+                 # the sha points to a peeled tag; we should either
\ No newline at end of file
