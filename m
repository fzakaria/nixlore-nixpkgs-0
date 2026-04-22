From: "Kolkman" <Kolkman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/telegraf: fails to launch when environmentFiles is set
Date: Wed, 22 Apr 2026 15:31:48 +0000
Message-ID: <512435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512435
X-GitHub-Login: Kolkman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

service.telegraf: fails to launch when environmentFiles is set.

I am trying to run telegraf as a service using sops for password management.

Because of that I am using environmentFiles (`environmentFiles = [config.sops.secrets.influx_token.path];`). That means that the [telegraf.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/telegraf.nix) (lines 59-63) will set  `/var/run/telegraf/config.toml` as the `finalConfigFile`. That `finalConfigFile` is created through the `ExecStartPre` script created in lines 75-79.  The problem is that it pipes its output in `/var/run/telegraf/config.toml` while the `/var/run/telegraf` (i.e. `\run\telegraf`  directory does not exist. 

I believe the failure to create `/run/telegraf` is a bug.

### Steps to reproduce

Enable services.telegraf with environmentFiles defined.

### Expected behaviour

Service starts.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.22, NixOS, 26.05 (Yarara), 26.05.20260416.b86751b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/i2gsp87gqp16whm9mw0ybk9n84zir01x-source`

### Notify maintainers

@Mic92 @roblabla @timstott @zowoq

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512435
