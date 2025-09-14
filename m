From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] various: clean up 'meta = with lib; { ... }'
Date: Sun, 14 Sep 2025 01:26:13 +0000
Message-ID: <442787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442787
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was generated using:

[github.com:booxter/nix-clean_with-lib](https://github.com/booxter/nix-clean_with-lib)/fix-with-lib-in-meta@6540275
```
--- before.json	2025-09-13 22:06:30
+++ after.json	2025-09-13 22:08:39
@@ -826078,7 +826078,7 @@
       "maintainersPosition": {
         "column": 5,
         "file": "/Users/ihrachyshka/src/nixpkgs/pkgs/by-name/ep/epoll-shim/package.nix",
-        "line": 41
+        "line": 42
       },
       "name": "epoll-shim-0.0.20240608",
       "outputsToInstall": [
```
Some stats from one of the recent commit hashes:
```
$ git rev-parse --short HEAD
a85985a1a6cf

$ git grep 'meta = with ' | wc -l
504

$ git checkout HEAD~

$ git grep 'meta = with ' | wc -l
18294

$ python -c 'print(f"%.4f" % (504./18294))'
0.0276
```
The PR was specifically crafted to hit zero rebuilds to allow for mechanical validation. You can reproduce the patch using the generation script located [here](https://github.com/booxter/nix-clean_with-lib/blob/master/fix-with-lib-in-meta).

Note to reviewers: I'm sure this PR will clash with other patches. I am happy to refresh it when someone is ready to mechanically review the PR and merge it. Let me know!

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/442787
base-commit: c659633bbfeeb25a2e6d70fb086299d989e248f7
