From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/crowdsec-firewall-bouncer: init module
Date: Thu, 25 Sep 2025 17:39:11 +0000
Message-ID: <446106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446106
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #358457

Initialize a module for configuring the CrowdSec Firewall Bouncer, fetching decisions from a CrowdSec API and applying them to the configured firewall.

This module defaults to a configuration that connects to the `services.crowdsec` local API such that a configuration like:
```nix
{
  services.crowdsec-firewall-bouncer.enable = true;
}
```
would work as intended, but should be configurable enough that it can support other types of configuration (e.g. leaving the user manage the rulesets itself, connect to an external CrowdSec API, etc.).

~~The module requires the user to manually register the bouncer to get the API key before enabling this module.
It may be possible to create another service that does this work automatically but this is not simple to do in a robust way and would not work when using an external CrowdSec API.~~
There is now an option (enabled by default if `config.services.crowdsec.enable` is set) to automatically register to the locally running crowdsec service, allowing for a no-manual-intervention setup.
This options is optional and the module still allows for other use-cases (e.g. specify an api_key to connect to an external CrowdSec API).

I have tested the `nftables` mode, both with the module creating the rulesets (`set-only = true`), or leaving the bouncer creating and updating them (`set-only = false`).
In both cases, the bouncer manages to create/update the appropriate `nftables` elements to block the IPs based on the current CrowdSec decisions.

I have not tested the `iptables` mode, where the bouncer will automatically create the ruleset for the `iptables` firewall. If one is able to test this case, I would be thankful.
I also did not write the creation of the ruleset for the `iptables` firewall as I was not too familiar on this topic.
-> Thus, I added an assertion when the user has set the `ipset` mode (the bouncer expects the ruleset to be created) and the `create_rulesets` option is left enabled.

I've only added myself as a maintainer but if others such as the crowdsec module maintainers want to also be added to this module, let me know and I will add you.

Upstream documentation and interesting files:
- [Documentation](https://docs.crowdsec.net/u/bouncers/firewall/)
- [Upstream systemd service file](https://github.com/crowdsecurity/cs-firewall-bouncer/blob/main/config/crowdsec-firewall-bouncer.service)
- [Upstream default config](https://github.com/crowdsecurity/cs-firewall-bouncer/blob/main/config/crowdsec-firewall-bouncer.yaml)

Pinging the maintainers of the `crowdsec` module: @M0ustach3 @TornaxO7 @06kellyjac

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
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/446106
base-commit: 2e3df261ab7bd835f060ea934c4c43a954654e95
