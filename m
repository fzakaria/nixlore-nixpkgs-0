From: "favonia" <favonia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/cloudflare-ddns: package new options and update assertions
Date: Wed, 01 Apr 2026 00:34:39 +0000
Message-ID: <505505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505505
X-GitHub-Login: favonia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add new NixOS module options to match recent upstream additions:

- `managedRecordsCommentRegex` and `managedWafListItemsCommentRegex` for selectively managing DNS records and WAF list items by comment, enabling multiple updater instances to share resources safely
- `ip4DefaultPrefixLen` and `ip6DefaultPrefixLen` for controlling CIDR prefix lengths used in WAF list entries
- `wafListItemComment` for setting fallback comments on WAF list items

Package previously missing upstream options:

- `tz` for configuring the timezone used in logging and cron parsing
- `quiet` and `emoji` under a new logging subgroup for controlling logging verbosity and style

Improve existing option descriptions to better reflect upstream behavior:

- Clarify that `domains`, `ip4Domains`, and `ip6Domains` are combined (not overriding), matching actual upstream semantics
- Reword `ttl`, `proxied`, `recordComment`, and `wafListDescription` as "fallback" values since the updater preserves existing values
- Mention `static.empty` in provider descriptions as an option for clearing managed content
- Remove `cloudflare.doh` from provider "common values" lists
- Fix minor punctuation in `apiTokenFile` description

Change `ip4Domains`, `ip6Domains`, `healthchecks`, `uptimeKuma`, and `shoutrrr` from `nullOr` types with `null` defaults to direct types with empty defaults (`[]` or `""`), simplifying the option interface and aligning the environment variable generation to only emit values when non-empty.

Rework assertions for correctness:

- Require `updateOnStart` when `updateCron` is `@once` (otherwise nothing would run)
- Refine `deleteOnStop` + `@once` check to allow it when providers are `none` or `static.empty` (safe deletion-only runs)
- Validate that at least one provider is actively used (not just enabled), accounting for whether domains are actually configured
- Add range validation for prefix length options

Add `AF_NETLINK` to `RestrictAddressFamilies` so that the `local.iface` provider can query network interfaces via netlink.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/505505
base-commit: 33d37b339dba37885ea13a77f01576af358791fb
