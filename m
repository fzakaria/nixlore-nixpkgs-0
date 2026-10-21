From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nginx: use uppercase size unit suffix
Date: Wed, 21 Oct 2026 13:25:32 +0000
Message-ID: <576833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576833
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nginx.org/en/docs/syntax.html
> # Sizes and offsets
> Sizes can be specified in bytes, kilobytes, or megabytes using the following suffixes:
> - `k` and `K` for kilobytes
> - `m` and `M` for megabytes
>
> For example, “`1024`”, “`8k`”, “`1m`”.
> Offsets can be also specified in gigabytes using the `g` or `G` suffixes.

Using uppercase can discriminate `m` for mebibytes in size or minute in time. Some time interval units remains lowercase such as `services.nginx.proxyCachePath.<name>.inactive`: https://github.com/NixOS/nixpkgs/blob/1120af34f89cc115dd90d40c298bde5d7da1d82d/nixos/modules/services/web-servers/nginx/default.nix#L1204-L1211 https://github.com/NixOS/nixpkgs/blob/1120af34f89cc115dd90d40c298bde5d7da1d82d/nixos/modules/services/web-servers/nginx/default.nix#L122-L128 https://nginx.org/r/proxy_cache_path
> Syntax: proxy_cache_path [...] [inactive=time] [...]

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576833
base-commit: 7384bcb0cd45ff0cc6043915b7e167d4fe111043
