From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] caddy: clean up withPlugins logic and support replacement
Date: Tue, 12 Aug 2025 11:59:52 +0000
Message-ID: <433072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433072
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rewrite the `withPlugins` script and add support for plugin replacement

supersedes #417247 and #430941

closes #430090

p.s. i'd like to apologize to @Nivalux, the base you are working on is a bit too hard to maintain so I feel like rewriting it is a better choice

pinging @vincentbernat @Nivalux @hgl for review

sample error output:
```
Running phase: installCheckPhase
Error: plugin "github.com/caddy-dns/cloudflare@f589a18c0f5d" have incorrect tag:
  specified: "github.com/caddy-dns/cloudflare@f589a18c0f5d"
  got: "github.com/caddy-dns/cloudflare@v0.2.2-0.20250724223520-f589a18c0f5d"
Error: plugin "github.com/WeidiDeng/caddy-cloudflare-ip@f53b62aa13cb" have incorrect tag:
  specified: "github.com/WeidiDeng/caddy-cloudflare-ip@f53b62aa13cb"
  got: "github.com/WeidiDeng/caddy-cloudflare-ip@v0.0.0-20231130002422-f53b62aa13cb"
Error: plugin "github.com/darkweak/souin=github.com/darkweak/souin@b2a08bf1141e059680c88040166b2a680db452e8" have incorrect tag:
  specified: "github.com/darkweak/souin=github.com/darkweak/souin@b2a08bf1141e059680c88040166b2a680db452e8"
  got: "github.com/darkweak/souin=github.com/darkweak/souin@v1.7.8-0.20250812092955-b2a08bf1141e"
Tips:
If:
  - you are using module replacement (e.g. `plugin1=plugin2@version`)
  - the provided Caddy plugin is under a repository's subdirectory, and `go.{mod,sum}` files are not in that subdirectory
  - you have custom build logic or other advanced use cases
Please consider:
  - set `doInstallCheck = false`
  - write your own `installCheckPhase` and override the default script
If you are sure this error is caused by packaging, or by caddy/xcaddy, raise an issue with upstream or nixpkgs
```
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/433072
base-commit: d479e7300964efb795f3e757b770f833f015bc09
