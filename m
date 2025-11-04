From: "chef-kyle" <chef-kyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/datadog-agent: fix runtime directory and upload retrying
Date: Tue, 04 Nov 2025 22:25:55 +0000
Message-ID: <458627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458627
X-GitHub-Login: chef-kyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes datadog-agent being unable to retry sending events, due to missing `/opt/datadog-agent/` on nixos:
```
datadog - (comp/forwarder/defaultforwarder@v0.56.2/default_forwarder.go:525 in sendHTTPTransactions) | Cannot compute the capacity of the retry queues: no such file or directory
```
(I'm realizing now that I have 25.05 as target rather than main, can fix)

It's a little bit hard to see why this fixes the issue, but basically:
 * Datadog uses the configuration's `run_path` to determine where to put the retry database, via `forwarder_storage_path`, which defaults to a path inside `run_path` - see https://github.com/DataDog/datadog-agent/pull/8208
 * datadog will read values for all configuration items by transforming `foo_bar` to `DD_FOO_BAR`
 * So...use systemd to make a nice directory for state and point datadog at it.
This is my first contribution to nix, will need to go through the proper steps to try it outside the configuration tree I already have.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/458627
base-commit: 7c1cd03aec4cb13be98471376202668eda6019b4
