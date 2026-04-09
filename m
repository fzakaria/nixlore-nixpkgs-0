From: "sector1209" <sector1209@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/beszel.agent: Default service unit hardening interferes with Intel iGPU monitoring
Date: Thu, 09 Apr 2026 12:04:27 +0000
Message-ID: <508301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508301
X-GitHub-Login: sector1209
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The service unit directives `NoNewPrivileges=true`, `PrivateUsers=true`, and `SystemCallFilter = [ "@system-service" ]` prevent monitoring of Intel iGPUs using `intel_gpu_top`. `PrivateDevices=true` also interferes although I believe this was fixed in https://github.com/NixOS/nixpkgs/pull/508090. Additionally, the `CAP_PERFMON` capability is required to run `intel_gpu_top` as a non-root user. To allow monitoring the service configuration must be overridden with:
```nix
  systemd.services.beszel-agent.serviceConfig = {
    # Enable CAP_PERFMON in service unit
    AmbientCapabilities = [ "CAP_PERFMON" ];
    CapabilityBoundingSet = [ "CAP_PERFMON" ];
    # Allow privilages to be inherited by child processes
    NoNewPrivileges = lib.mkForce false;
    # Prevent namespace scoping
    PrivateUsers = lib.mkForce false;
    # Allow Beszel agent to access devices generally
    PrivateDevices = lib.mkForce false;
    # Allow Beszel agent access to Intel GPU devices
    DeviceAllow = [
      "/dev/dri/card1 rw"
      "/dev/dri/renderD128 rw"
    ];
    # Prevent filtering of perf_event_open system calls
    SystemCallFilter = lib.mkForce [
      "@system-service"
      "perf_event_open"
    ];
  };
```
The [docs](https://beszel.dev/guide/gpu#environment-variables) also suggest lowering the `perf_event_paranoid` kernel parameter to <2, although I'm not sure if this is generally in the scope of a NixOS module. Similarly to https://github.com/NixOS/nixpkgs/issues/507976, the docs advise adding the GPU devices to the `DeviceAllow` list, as shown above.

### Steps to reproduce

Configure `services.beszel.agent` with the `services.beszel.agent.environment.GPU_COLLECTOR = "intel_gpu_top"` option. Post https://github.com/NixOS/nixpkgs/pull/508090 I think this would be configured automatically when `services.beszel.agent.environment.SKIP_gpu = false` (default) and `config.services.xserver.videoDrivers = [ "intel" ]`

### Expected behaviour

iGPU monitoring should be displayed in the Beszel hub.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Failure to configure the options mentioned above results in errors of `no valid GPU data` or the GPU data map being empty.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.13-2-pve, NixOS, 26.05 (Yarara), 26.05.20260405.68d8aa3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3+1`
 - nixpkgs: `/nix/store/gay80fqbpm2wakbsyd4in44gx0cwx3h5-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/508301
