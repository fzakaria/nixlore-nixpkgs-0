From: "sector1209" <sector1209@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/beszel.agent: PrivateDevices interferes with GPU monitoring
Date: Wed, 08 Apr 2026 15:36:36 +0000
Message-ID: <507976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507976
X-GitHub-Login: sector1209
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

With `PrivateDevices=true` in the `beszel-agent.service` unit the Beszel agent can't access GPU devices via nvidia-smi for monitoring. To allow access the service configuration must be overridden with
```nix
  systemd.services.beszel-agent.serviceConfig = {
    PrivateDevices = lib.mkForce false;
  };
```
which isn't obvious to users not familiar with the `PrivateDevices` configuration.
 
Since `PrivateDevices` is already conditional on `cfg.smartmon.enable` perhaps options, e.g. `cfg.GPUMonitoring.enable` and `cfg.GPUMonitoring.deviceAllow`, could be added, similarly to the existing smartmon options?

### Steps to reproduce

Configure `services.beszel.agent` with the `services.beszel.agent.environment.GPU_COLLECTOR` option.

### Expected behaviour

GPU monitoring should be successful and displayed in the Beszel hub.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.80, NixOS, 25.11 (Xantusia), 25.11.20260404.36a6011`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/bm5mzrcf29jr1i2jayy2aga9nl7q2wva-source`

### Notify maintainers

@BonusPlay 
@arunoruto 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507976
