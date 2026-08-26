From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/restic: Add noCache option to backups
Date: Wed, 26 Aug 2026 02:10:55 +0000
Message-ID: <556595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556595
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds a new NixOS service option, `services.restic.backups.<name>.noCache`. Restic, being designed for backing up to remote and cloud systems, keeps a local cache of data by default for faster access to previously read data. However, this cache can result in worse performance when accessing a local repository (especially if the cache would be on the same storage device as the repository). Restic includes a command-line option to disable the cache, `--no-cache`. With this PR, setting `noCache = true` causes the associated systemd service to pass this flag to restic to disable the cache.

The service does already have options for adding arguments to restic calls, namely `extraBackupArgs`, `pruneOpts`, and `checkOpts`. (There's also `extraOptions`, but that's specifically for `--option` flags.) However, I believe these options aren't a sufficient alternative to this PR for three reasons: 1) Setting the `--no-cache` option will generally be intended as an all-or-nothing option, so specifying it with these options would mean having to specify it three times, which is more error-prone. 2) Setting the options this way doesn't provide the flag automatically to the wrapper created by `createWrapper`, which can further result in mistakes. 3) As of #387116, the service can run `restic unlock`, with no option to add arguments to the call, meaning it will always try to initialize a cache if it performs a prune step.

An important note about this PR is how the option is passed to restic. It seems like these kinds of options are usually passed to the service via environment variables, but as far as I can see, there is no environment variable equivalent to `--no-cache`. I assume this is using environment variable as a form of setting precedence (as the command-line arguments usually supersede the environment variables), so this could cause complications if the user tries to combine `noCache = true` with other cache-specific arguments (like `--with-cache` or `--cache-dir`). However, I don't see much workaround to this, and having `noCache = true` disable caching more aggressively like this should be a good enough solution.

## Things done

- ~~Built~~ Tested on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all ~~binary files, usually in `./result/bin/`~~ services.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556595
base-commit: d1c8f2816bfd467b0b407ef9788afa0a86d6b04a
