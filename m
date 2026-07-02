From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/lk-jwt-service: rethink configuration
Date: Thu, 02 Jul 2026 15:57:42 +0000
Message-ID: <537858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537858
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The `lk-jwt-service` used for Matrix RTC Calling has a confusing and apparently broken configuration.

I suggest we adapt this module to use an `environmentFile` option. This follows the common configuration practice and allows for secure configuration with tools like sops-nix.

### Steps to reproduce

I tried using the `services.lk-jwt-service.keyFile` option, but it appears in the [upstream source code](https://github.com/element-hq/lk-jwt-service/blob/main/config.go#L57) that this file now only takes exactly one key and one value, whereas the NixOS option implies there could be a mapping of multiple key-value pairs.

Trying to configure solely via setting environment variables (the method recommended by upstream) through `systemd.services.lk-jwt-service.environment` results in the error `error: The option `services.lk-jwt-service.keyFile' was accessed but has no value defined. Try setting the option.`, so we are practically forced to at least once write one key-value to a file.

### Expected behaviour

`lk-jwt-service` can be configured on NixOS in a similar manner to [upstream documentation](https://github.com/element-hq/lk-jwt-service#%EF%B8%8F-configuration).

### Screenshots

_No response_

### Relevant log output

```console
Jul 02 15:36:14 skylab systemd[1]: lk-jwt-service.service: Scheduled restart job, restart counter is at 18.
Jul 02 15:36:14 skylab systemd[1]: Starting Minimal service to issue LiveKit JWTs for MatrixRTC...
Jul 02 15:36:14 skylab systemd[1]: Started Minimal service to issue LiveKit JWTs for MatrixRTC.
Jul 02 15:36:14 skylab lk-jwt-service[92818]: 2026/07/02 15:36:14 invalid key secret file format!
Jul 02 15:36:14 skylab systemd[1]: lk-jwt-service.service: Main process exited, code=exited, status=1/FAILURE
Jul 02 15:36:14 skylab systemd[1]: lk-jwt-service.service: Failed with result 'exit-code'.
Jul 02 15:36:15 skylab systemd[1]: Stopped Minimal service to issue LiveKit JWTs for MatrixRTC.
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.05 (Yarara), 26.05.20260630.95ca1e2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/bdn0zqq9mqdc9ccwfnamx4lax9163xr1-source`


### Notify maintainers

@quadratical
@kilimnik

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
GitHub: https://github.com/NixOS/nixpkgs/issues/537858
