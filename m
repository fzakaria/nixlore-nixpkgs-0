From: "yamashitax" <yamashitax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin regressions from autoconf update on staging-next
Date: Thu, 23 Apr 2026 22:54:21 +0000
Message-ID: <511329.c4308843944@nixpkgs.nixlore.dev>
In-Reply-To: <511329@nixpkgs.nixlore.dev>
References: <511329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511329#issuecomment-4308843944
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT:

Have this issue with the following packages as well:
* `libredwg`
* `libspf2`
----------
> [ ]  `guile-git` (1 Darwin jobs; `aarch64-darwin`; builds `326221124`)
>   Root Hydra: [`326221124`](https://hydra.nixos.org/build/326221124/log)
>   Example jobs: [`guile-git.aarch64-darwin`](https://hydra.nixos.org/build/326221124)

`guile-git` can not be built by adding `CFLAGS` nor by pinning `autoconf`.

```
[0;32mPASS[m: tests/notes.scm - Note is successfully read
[0;32mPASS[m: tests/notes.scm - Note message matches
[0;32mPASS[m: tests/notes.scm - Note message matches
[0;32mPASS[m: tests/repository.scm - repository-init
[0;32mPASS[m: tests/repository.scm - repository-init bare
[1;34mSKIP[m: tests/clone.scm - clone-auth-ssh-agent
PASS: git_signature
[0;32mPASS[m: tests/reference.scm - reference-name
[0;32mPASS[m: tests/reference.scm - reference-target
[0;32mPASS[m: tests/reference.scm - reference-name->oid
[0;32mPASS[m: tests/reference.scm - reference-shorthand
[0;32mPASS[m: tests/repository.scm - repository-index
[0;32mPASS[m: tests/repository.scm - repository-empty?
[0;32mPASS[m: tests/repository.scm - repository-open, non-existent file
[0;32mPASS[m: tests/repository.scm - repository-bare?
[0;32mPASS[m: tests/repository.scm - repository-shallow?
[0;32mPASS[m: tests/repository.scm - repository-directory
[0;32mPASS[m: tests/repository.scm - repository-common-directory
[0;32mPASS[m: tests/repository.scm - repository-discover
[1;34mSKIP[m: tests/repository.scm - repository-close!
[0;32mPASS[m: tests/repository.scm - openable-repository?, does not exist
[0;32mPASS[m: tests/repository.scm - openable-repository?
[0;32mPASS[m: tests/remote.scm - remote lookup & name
[0;32mPASS[m: tests/reset.scm - reset hard
[0;32mPASS[m: tests/remote.scm - remote lookup, not found
[0;32mPASS[m: tests/remote.scm - remote-url
[0;32mPASS[m: tests/remote.scm - remote-set-url!
[0;32mPASS[m: tests/remote.scm - remote-default-branch
[0;32mPASS[m: tests/remote.scm - remote-ls (detached)
[1;34mSKIP[m: tests/clone.scm - clone-and-fetch-auth-ssh-credentials
[1;34mSKIP[m: tests/clone.scm - clone + transfer-progress
[0;32mPASS[m: tests/rev-parse.scm - revparse-single
[0;32mPASS[m: tests/clone.scm - clone beyond timeout
[0;32mPASS[m: tests/revwalker.scm - revwalk-push!, revwalk-next!, revwalk-reset!
[0;32mPASS[m: tests/revwalker.scm - revwalk-reset!
[0;32mPASS[m: tests/revwalker.scm - revwalk-push-range!
[0;32mPASS[m: tests/revwalker.scm - revwalk-hide!
[0;32mPASS[m: tests/repository.scm - repository-is-bare?
[0;32mPASS[m: tests/reset.scm - reset soft
[0;32mPASS[m: tests/remote.scm - remote-fetch with refspecs
[0;32mPASS[m: tests/status.scm - empty status list
[0;32mPASS[m: tests/status.scm - untracked file count
[0;32mPASS[m: tests/status.scm - untracked file name
[0;32mPASS[m: tests/status.scm - status-entries length
[0;32mPASS[m: tests/status.scm - status-entries type
[0;32mPASS[m: tests/status.scm - untracked file status
[0;32mPASS[m: tests/status.scm - empty status list
[0;32mPASS[m: tests/status.scm - status-entries length
[0;32mPASS[m: tests/status.scm - unstaged file status
make[2]: *** [Makefile:1176: tests/settings.log] Segmentation fault: 11
make[2]: *** ファイル 'tests/settings.log'　を削除します
make[2]: *** 未完了のジョブを待っています....
PASS: git_error
[0;32mPASS[m: tests/submodule.scm - repository-submodules, empty
[0;32mPASS[m: tests/submodule.scm - lookup-submodule, not found
[0;32mPASS[m: tests/submodule.scm - submodule-add
[0;32mPASS[m: tests/submodule.scm - lookup-submodule
[0;32mPASS[m: tests/submodule.scm - submodule-update
[0;32mPASS[m: tests/submodule.scm - submodule-update with options
[0;32mPASS[m: tests/tag.scm - lightweight tag
[0;32mPASS[m: tests/tag.scm - tag is identical to root commit
[0;32mPASS[m: tests/tag.scm - create lightweight tag, invalid specification
[0;32mPASS[m: tests/tag.scm - create lightweight tag, name already exists
[0;32mPASS[m: tests/tag.scm - overwrite lightweight tag
[0;32mPASS[m: tests/tag.scm - create annotated tag
[0;32mPASS[m: tests/tag.scm - tag-message
[0;32mPASS[m: tests/tag.scm - tag foreach
[0;32mPASS[m: tests/tag.scm - tag fold
[0;32mPASS[m: tests/tree.scm - commit-tree tree-id
[0;32mPASS[m: tests/tree.scm - tree-walk list files
[0;32mPASS[m: tests/tree.scm - tree-list
[0;32mPASS[m: tests/tree.scm - tree-entry-byname
[0;32mPASS[m: tests/tree.scm - tree-entry-bypath
[0;32mPASS[m: tests/tree.scm - tree-entry-type
make[2]: ディレクトリ '/nix/var/nix/builds/nix-build-guile-git-0.10.0.drv-24705-2927962192/source' から出ます
make[1]: *** [Makefile:1159: check-TESTS] エラー 2
make[1]: *** 未完了のジョブを待っています....
PASS: git_strarray
PASS: git_status_options
PASS: git_diff_file
PASS: git_diff_binary_file
PASS: git_diff_delta
PASS: git_diff_binary
PASS: git_status_entry
PASS: git_diff_line
PASS: git_diff_hunk
PASS: git_config_entry
PASS: git_proxy_options
PASS: git_indexer_progress
PASS: git_remote_callbacks
PASS: git_fetch_options
PASS: git_checkout_options
PASS: git_clone_options
PASS: git_submodule_update_options
PASS: git_remote_head
PASS: git_describe_options
PASS: git_describe_format_options
PASS: git_diff_options
make[1]: ディレクトリ '/nix/var/nix/builds/nix-build-guile-git-0.10.0.drv-24705-2927962192/source' から出ます
make: *** [Makefile:1372: check-am] エラー 2
```

```diff
diff --git a/patch b/patch
new file mode 100644
index 0000000000..e69de29bb2
diff --git a/pkgs/by-name/gu/guile-git/package.nix b/pkgs/by-name/gu/guile-git/package.nix
index 061dddf2d5..2cb74d2f60 100644
--- a/pkgs/by-name/gu/guile-git/package.nix
+++ b/pkgs/by-name/gu/guile-git/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitLab,
   fetchpatch,
+  autoconf269,
   guile,
   libgit2,
   scheme-bytestructures,
@@ -39,6 +40,7 @@
 
   strictDeps = true;
   nativeBuildInputs = [
+    autoconf269
     autoreconfHook
     guile
     pkg-config
@@ -54,6 +56,8 @@
   doCheck = true;
   makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
 
+  configureFlags = [ "CFLAGS=-std=gnu17" ];
+
   enableParallelBuilding = true;
 
   # Skipping proxy tests since it requires network access.
```
