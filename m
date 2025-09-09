From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs-review: fails on darwin with unrelated error
Date: Tue, 09 Sep 2025 10:26:32 +0000
Message-ID: <441423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441423
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I run `nixpkgs-review` on the top of the latest master on darwin, it fails on an error in some unrelated package.

### Steps to reproduce

Run
```
git switch 93b5a8733b8dd5a96f0b3f52b8c302adfef874f4
nix run 'nixpkgs/93b5a8733b8dd5a96f0b3f52b8c302adfef874f4#nixpkgs-review' rev HEAD
```
### Expected behaviour

I would expect this to build the package in the head commit

### Screenshots

_No response_

### Relevant log output
```console
❯ nix run 'nixpkgs/93b5a8733b8dd5a96f0b3f52b8c302adfef874f4#nixpkgs-review' rev HEAD
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 14, done.
remote: Counting objects: 100% (10/10), done.
remote: Compressing objects: 100% (10/10), done.
remote: Total 14 (delta 3), reused 0 (delta 0), pack-reused 4 (from 1)
Unpacking objects: 100% (14/14), 27.90 KiB | 1.21 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   d6a7143bc425..888d0773245c  master     -> refs/nixpkgs-review/0
$ git worktree add /Users/nknezevi1/.cache/nixpkgs-review/rev-93b5a8733b8dd5a96f0b3f52b8c302adfef874f4/nixpkgs 888d0773245cc404f56ec8d0acbd53244d1ceed2
Preparing worktree (detached HEAD 888d0773245c)
Updating files: 100% (48925/48925), done.
HEAD is now at 888d0773245c neocmakelsp: 0.8.23 -> 0.8.25 (#441315)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/nknezevi1/.cache/nixpkgs-review/rev-93b5a8733b8dd5a96f0b3f52b8c302adfef874f4/nixpkgs nixpkgs-overlays=/tmp/tmpjdwzmc0y -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
error:
       … while querying the derivation named 'chicken-glut-1.20'

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'chicken-glut-1.20'
         whose name attribute is located at /Users/nknezevi1/.cache/nixpkgs-review/rev-93b5a8733b8dd5a96f0b3f52b8c302adfef874f4/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:538:13

       … while evaluating attribute 'CSC_OPTIONS' of derivation 'chicken-glut-1.20'
         at /Users/nknezevi1/.cache/nixpkgs-review/rev-93b5a8733b8dd5a96f0b3f52b8c302adfef874f4/nixpkgs/pkgs/development/compilers/chicken/5/overrides.nix:27:5:
           26|   addToCscOptions = opt: old: {
           27|     CSC_OPTIONS = lib.concatStringsSep " " ([ old.CSC_OPTIONS or "" ] ++ lib.toList opt);
             |     ^
           28|   };

       … while calling the 'concatStringsSep' builtin
         at /Users/nknezevi1/.cache/nixpkgs-review/rev-93b5a8733b8dd5a96f0b3f52b8c302adfef874f4/nixpkgs/pkgs/development/compilers/chicken/5/overrides.nix:27:19:
           26|   addToCscOptions = opt: old: {
           27|     CSC_OPTIONS = lib.concatStringsSep " " ([ old.CSC_OPTIONS or "" ] ++ lib.toList opt);
             |                   ^
           28|   };

       … while evaluating a path segment
         at /Users/nknezevi1/.cache/nixpkgs-review/rev-93b5a8733b8dd5a96f0b3f52b8c302adfef874f4/nixpkgs/pkgs/development/compilers/chicken/5/overrides.nix:94:10:
           93|     // (addToCscOptions [
           94|       "-I${(lib.getDev pkgs.libglut)}/include"
             |          ^
           95|       "-I${(lib.getDev pkgs.libGL)}/include"

       error: cannot coerce null to a string: null
$ git worktree remove -f /Users/nknezevi1/.cache/nixpkgs-review/rev-93b5a8733b8dd5a96f0b3f52b8c302adfef874f4/nixpkgs
Traceback (most recent call last):
  File "/nix/store/jrwzjvcixg96z9f70mbq82d1qdvcrfzg-nixpkgs-review-3.5.0/bin/.nixpkgs-review-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/jrwzjvcixg96z9f70mbq82d1qdvcrfzg-nixpkgs-review-3.5.0/lib/python3.13/site-packages/nixpkgs_review/__init__.py", line 11, in main
    cli.main(command, args)
    ~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/jrwzjvcixg96z9f70mbq82d1qdvcrfzg-nixpkgs-review-3.5.0/lib/python3.13/site-packages/nixpkgs_review/cli/__init__.py", line 382, in main
    return cast("str", args.func(args))
                       ~~~~~~~~~^^^^^^
  File "/nix/store/jrwzjvcixg96z9f70mbq82d1qdvcrfzg-nixpkgs-review-3.5.0/lib/python3.13/site-packages/nixpkgs_review/cli/rev.py", line 14, in rev_command
    return review_local_revision(
        f"rev-{commit}",
    ...<4 lines>...
        print_result=args.print_result,
    )
  File "/nix/store/jrwzjvcixg96z9f70mbq82d1qdvcrfzg-nixpkgs-review-3.5.0/lib/python3.13/site-packages/nixpkgs_review/review.py", line 926, in review_local_revision
    review.review_commit(builddir.path, args.branch, commit, staged, print_result)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/jrwzjvcixg96z9f70mbq82d1qdvcrfzg-nixpkgs-review-3.5.0/lib/python3.13/site-packages/nixpkgs_review/review.py", line 578, in review_commit
    self.build_commit(branch_rev, reviewed_commit, staged),
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/jrwzjvcixg96z9f70mbq82d1qdvcrfzg-nixpkgs-review-3.5.0/lib/python3.13/site-packages/nixpkgs_review/review.py", line 343, in build_commit
    base_packages: dict[System, list[Package]] = list_packages(
                                                 ~~~~~~~~~~~~~^
        self.builddir.nix_path,
        ^^^^^^^^^^^^^^^^^^^^^^^
    ...<2 lines>...
        n_threads=self.num_parallel_evals,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/jrwzjvcixg96z9f70mbq82d1qdvcrfzg-nixpkgs-review-3.5.0/lib/python3.13/site-packages/nixpkgs_review/review.py", line 695, in list_packages
    results[system] = future.result()
                      ~~~~~~~~~~~~~^^
  File "/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/concurrent/futures/_base.py", line 449, in result
    return self.__get_result()
           ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/concurrent/futures/_base.py", line 401, in __get_result
    raise self._exception
  File "/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/concurrent/futures/thread.py", line 59, in run
    result = self.fn(*self.args, **self.kwargs)
  File "/nix/store/jrwzjvcixg96z9f70mbq82d1qdvcrfzg-nixpkgs-review-3.5.0/lib/python3.13/site-packages/nixpkgs_review/review.py", line 668, in _list_packages_system
    raise NixpkgsReviewError(msg)
nixpkgs_review.errors.NixpkgsReviewError: Failed to list packages: nix-env failed with exit code 1
```
### Additional context

_No response_

### System metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.29.0`
 - nixpkgs: `/nix/store/qah0y73x1jkvqlxjwalq0r1a9w2qq34w-nixpkgs-src`
```
### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/441423
