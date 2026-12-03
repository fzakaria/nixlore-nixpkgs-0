From: "mobsenpai" <mobsenpai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/rog-control-center: autoStart fails to build with asusctl 6.5.0 due to renamed .desktop file
Date: Thu, 03 Dec 2026 20:34:34 +0000
Message-ID: <597200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597200
X-GitHub-Login: mobsenpai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Enabling `programs.rog-control-center.autoStart = true;` fails during `nixos-rebuild` on NixOS 26.11 (`asusctl-6.5.0`) because the module still copies `rog-control-center.desktop`, whereas `asusctl` 6.5.0 installs `org.opengamingcollective.rog-control-center.desktop`.


### Steps to reproduce

1. Configure in NixOS (`26.11` with `asusctl-6.5.0`):
   ```nix
   programs.rog-control-center = {
     enable = true;
     autoStart = true;
   };
   ```
2. Run `sudo nixos-rebuild switch` (or `build`).

### Minimal reproducer

```nix

```

### Expected behaviour

`autostart-rog-control-center.drv` should copy `${cfg.package}/share/applications/org.opengamingcollective.rog-control-center.desktop` instead of `rog-control-center.desktop` in `nixos/modules/programs/rog-control-center.nix`.

### Screenshots

_No response_

### Relevant log output

```console
### Build log


error: Cannot build '/nix/store/kyn8rrpd3p61wby9763kygwbz413fzl6-autostart-rog-control-center.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/xpwfg1gp8065nxxchr7zlamx7hchi89h-autostart-rog-control-center
       Last 1 log lines:
       > cp: cannot stat '/nix/store/s9vasiws2ihbmmm0da2zhhdhplsfrhjh-asusctl-6.5.0/share/applications/rog-control-center.desktop': No such file or directory
```

### Additional context

Checking `/nix/store/*-asusctl-6.5.0/share/applications/` confirms the installed file is:
`org.opengamingcollective.rog-control-center.desktop`

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux, NixOS, 26.11 (26.11.20261202.ddb397f)`
- multi-user?: `yes`
- sandbox: `yes`
- nixpkgs: `26.11.20261202.ddb397f`

### Notify maintainers

@K900  @aacebedo  @yuannan 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/597200
