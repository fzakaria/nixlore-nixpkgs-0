From: "capt-green" <capt-green@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.zabbixServer: rebuild-switch fails if package option is not explicitly set up
Date: Sat, 20 Sep 2025 15:20:55 +0000
Message-ID: <444669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444669
X-GitHub-Login: capt-green
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`nixos-rebuild switch` fails if `package` option is not explicitly set up for `zabbixServer` service

### Steps to reproduce

Add `zabbixServer` service without setting `package` option, then rebuild the system

### Expected behaviour

`services.zabbixServer` is installed with some default package if it is not explicitly configured; OR user receives an error on `package` param not being properly set in the config

### Screenshots

_No response_

### Relevant log output
```console
… while evaluating the option `services.zabbixServer.package':

(stack trace truncated; use '--show-trace' to show the full, detailed trace)

error: attribute 'server-pgsql' missing
at /home/ak/Repos/nixpkgs/nixos/modules/services/monitoring/zabbix-server.nix:83:78:
82|         default =
83|           if cfg.database.type == "mysql" then pkgs.zabbix.server-mysql else pkgs.zabbix.server-pgsql;
|                                                                              ^
84|         defaultText = literalExpression "pkgs.zabbix.server-pgsql";
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.48, NixOS, 25.11 (Xantusia), 25.11.git.3c4fcd63cM`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.5`
- channels(root): `"home-manager-25.05.tar.gz, nixos-25.05, nixos-unstable"`
- nixpkgs: `/home/ak/Repos/nixpkgs`

### Notify maintainers

@bstanderline @mmahut @PsyanticY

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/444669
