From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_stalwart_0.15.5_=E2=86=92_0.16.0_(+ui,spamrules?= =?utf-8?q?)?=
Date: Mon, 20 Apr 2026 21:20:09 +0000
Message-ID: <511880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511880
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

stalwart

### Upstream version

0.16.0

### Nixpkgs version

0.15.5

### Changelog

https://github.com/stalwartlabs/stalwart/blob/main/UPGRADING/v0_16.md

### Additional context

https://github.com/stalwartlabs/stalwart/discussions/3004

Tracking issue for the major rework of the stalwart configuration system, ideally so we can include it in the nixos-26.05 release.

`apply` supports a `--file` path, I assume stalwart needs to be running in order to apply a configuration.

I assume we should simply run this as a `systemd.services.<name>.serviceConfig.ExecStartPost` or as a separate OneShot service that requires stalwart to be running, although neither would be perfect at the moment as https://github.com/stalwartlabs/stalwart/issues/283 isn't incorporated yet. (Might be worth using such a patch over some miserable bash scripts :'))

https://stalw.art/docs/management/cli/apply/

> **For Ansible, NixOS, Terraform, and other declarative tooling:** the small `config.json` is still a plain file and can be managed with existing tooling exactly as before. Everything that used to live in TOML is now managed through [`stalwart-cli apply`](https://stalw.art/docs/management/cli/apply), which accepts a declarative plan file and idempotently reconciles the live server state to match it, creating what is missing, updating what has changed, and removing what the plan no longer declares. This is the same pattern used by CockroachDB (cluster settings via SQL/CLI), Consul (KV store), Elasticsearch (`PUT /_cluster/settings`), and HashiCorp Vault (CLI/API for policies and secrets); infrastructure-as-code tooling targets the API rather than a file. The workflow becomes: commit the declarative plan to version control, deploy `config.json` through existing tooling, and invoke `stalwart-cli apply` as an idempotent step in a playbook or activation script.

### Notify maintainers

@happysalada, @onny, @oddlama, @pandapip1, @norpol

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511880
