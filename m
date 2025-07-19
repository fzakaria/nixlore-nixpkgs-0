From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] liquibase: disable analytics/telemetry which is on by default since `v4.30` (since NixOS 25.05)
Date: Sat, 19 Jul 2025 21:54:42 +0000
Message-ID: <426771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426771
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

liquibase introduced analytics activated on by default.

- https://www.liquibase.com/blog/product-update-liquibase-now-collects-anonymous-usage-analytics
- https://github.com/liquibase/liquibase/issues/6503

As per the discussion of https://discourse.nixos.org/t/update-on-telemetry/60777 and others there should either be a meta tag added or it disabled by default. I don't think it's collecting "sensitive" information, but I do think it's not good practice for a low-level component sending analytics. This may introduce issues running liquibase in (Nix) sandboxes etc otherwise.

Users who may continue contributing can set `export LIQUIBASE_ANALYTICS_ENABLED=true` (as outlined by the blog).

 ```bash
$ export LIQUIBASE_ANALYTICS_ENABLED=true; bash -x ./result/bin/liquibase --help |& grep -i LIQUIBASE_ANALYTICS
+ export LIQUIBASE_ANALYTICS_ENABLED=true
+ LIQUIBASE_ANALYTICS_ENABLED=true
                               'LIQUIBASE_ANALYTICS_ENABLED')
$ export LIQUIBASE_ANALYTICS_ENABLED=; bash -x ./result/bin/liquibase --help |& grep -i LIQUIBASE_ANALYTICS
+ export LIQUIBASE_ANALYTICS_ENABLED=false
+ LIQUIBASE_ANALYTICS_ENABLED=false
                               'LIQUIBASE_ANALYTICS_ENABLED')
```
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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and others READMEs.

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

cc @jsoo1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/426771
base-commit: da1943d3cacdfd3a33bca4d309f32f96848c50a1
