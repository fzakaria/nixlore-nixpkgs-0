From: "baodrate" <baodrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/polkit: service restarts unnecessarily
Date: Thu, 08 Oct 2026 21:28:52 +0000
Message-ID: <571880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571880
X-GitHub-Login: baodrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The polkit service is restarted way too often. It could be a *reload* instead.

* polkit's authorizations aren't persisted, so on restart you have to reauth again, even when `ExpirationSeconds` (`polkitd.conf(5)`) hasn't passed
* polkit prompts that are open might have to be restarted (I think this depends on how the auth agents are implemented)

`config.system.path` is in `systemd.services.polkit.restartTriggers`. so polkit is restarted on nearly every switch. 

https://github.com/NixOS/nixpkgs/blob/a06310451a217d1557d029c82c8937ce1fc10a6c/nixos/modules/security/polkit.nix#L114-L118



### Steps to reproduce

- do something that requires polkit auth 
  - e.g. `systemctl start sshd` as a non-root user
- repeat the command, notice that the auth is cached (no polkit prompt)
- `nixos-rebuild switch` to something with a different `/run/current-system/sw`
  - e.g. add a package to `environment.systemPackages`
- notice that `polkit.service` has restarted
- repeat the command from the first step, notice that you have to authenticate again


### Expected behaviour

polkit should not restart unless the `config.security.polkit.package` (or `config.security.polkit.extraArgs`) is actually changed.

When polkit rules in the system are changed the polkit service should reload them instead.

i.e. `config.system.path` should be in the service's `reloadTriggers` rather than its `restartTriggers`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

`systemd.services.polkit.restartTriggers` was added 2014-04-19 (https://github.com/NixOS/nixpkgs/commit/fa9ed04997cc07d0782b79ec1929af2ac24e0045) and SIGHUP/`systemctl reload` wasn't supported until polkit-org/polkit#495 ([polkit 126](https://github.com/polkit-org/polkit/releases/tag/126); 2025-01-13)

`systemd.services.polkit.reloadTriggers` was added https://github.com/NixOS/nixpkgs/pull/460903 (2025-11-12)

polkit has filesystem watching built-in so ideally it wouldn't require the systemd reload. but I think this doesn't work on nixOS because `/run/current-system/sw` is a symlink and I think the inotify watcher sticks to the inode of the previous deriv



### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.11 (Zokor), 26.11.20261001.c59305b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/fd5qgysvbfx27wj651swlr899w6jnbwd-source`


### Notify maintainers

@zimward 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/571880
