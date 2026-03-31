From: "melnary" <melnary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] datadog-agent: include data directories from integrations into configuration
Date: Tue, 31 Mar 2026 05:37:39 +0000
Message-ID: <505193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505193
X-GitHub-Login: melnary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the default Datadog integration data/configurations into the agent configuration directories.

There are Datadog integrations which have expectations about the files which are included in their respective integration directories under `/etc/datadog-agent/conf.d/<integration.d>/`, and have functionality which depends on specific files being there. For example, the integration we were trying to set up, SNMP, ships with various different profiles which SNMP can use to match devices it auto-discovers on the network to these profiles, which allows Datadog to correctly scrape these devices.

Currently, the only file within the configuration directory of a Datadog integration is our generated `conf.yaml` file, but the default installation of the agent, as well as the Python modules, ship with the default set of files already included, which we can use to fill the configuration directories, thus allowing, for example, SNMP to be used correctly. SNMP for example, stores profiles in folders `/etc/datadog-agent/conf.d/snmp.d/default_profiles` and `/etc/datadog-agent/conf.d/snmp.d/default_profiles`. Without these definitions, auto-discovery is completely unsupported.

The Datadog enterprise support team is also of the expectation that these files are there, and they offer support with that assumption in mind. When my team and I were in talks with Datadog regarding SNMP, their process explicitly included the profile listings, using them, and manipulating them, a workflow which prior to these changes was not fully possible. Though the NixOS package and module are not directly supported by them, I believe it's still valuable to make usability of `datadog-agent` within NixOS as smooth as possible, both for private users and companies.

It'd be great if someone has any feedback on this change, we've been running it in production on our NixOS server fleet, and it allowed us to use Datadog far more effectively than the current implementation within nixpkgs allows, and I believe it makes sense to upstream, as the benefit is high with practically no downside. Any help is really appreciated!! :)

I've added myself to the maintainer list of `datadog-agent`, to help out with future integration fixing and packaging, as I already maintain this package and module in my day-job, however I can take myself back out of the list again, if you would like! ^^

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/505193
base-commit: 2f4fd5e1abf9bac8c1d22750c701a7a5e6b524c6
