From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchPnpmDeps: don't fail on empty lockfile
Date: Sun, 26 Apr 2026 16:42:01 +0000
Message-ID: <513736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513736
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the lockfile is empty, no files will be put in the output directory.  In this case, the find invocations produce an empty list of results.  xargs' default behaviour is to always invoke its command at least once;  if its input is empty, then its command will not be passed any  filenames. This produces an invocation like `chmod 555`, with no further operands. chmod, however,  fails in this case, expecting an operand. So we need to tell xargs not  to invoke its command at all in the case of empty input.

I went looking for some examples of fetchPnpmDeps tests to pattern off, since this is an almost ideal bug to have a regression test for (literally no network access needed!), but I couldn't find any; figuring out a good way to set up tests for it is more effort than I want to spend on this, so no test is being added. If there are some and I just missed them, I'm happy to amend the PR and add to their number. In their absence, I offer an assurance that I have manually tested it and found the patch fixed the failure I saw (albeit rebased on a commit from a few days ago instead of the present master).

Because this is only fixing a case that was failing builds before, this shouldn't change any previously-working output and hence isn't a fetcher version change. (I think, anyway!)

## Things done

- Built on platform:
  - [x] x86_64-linux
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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/513736
base-commit: 63d569f5b3e2ebfe2406fc18b9c0c9f17faebf33
