From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/clight: settings not representable
Date: Sun, 15 Nov 2026 23:56:38 +0000
Message-ID: <588808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588808
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

`services.clight.settings` is incapable of representing [`monitor_override`](https://github.com/FedeDP/Clight/blob/4.11/Extra/config/modules.conf.d/sensor.conf), which is structured as a [libconfig](https://hyperrealm.github.io/libconfig/) list of groups.

### Steps to reproduce

Attempt to set e.g.:

```nix
services.clight.settings.monitor_override = [
  {
    monitor_id = "example_1";
    ac_regression_points = [ 0.0 0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8 0.9 1.0 ];
    batt_regression_points = [ 0.0 0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8 0.9 1.0 ];
  }
  {
    monitor_id = "example_2";
    ac_regression_points = [ 0.0 0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8 0.9 1.0 ];
    batt_regression_points = [ 0.0 0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8 0.9 1.0 ];
  }
];
```

### Expected behaviour

The Clight configuration file should contain:

```
monitor_override:
(
    {
        monitor_id = "example_1";
        ac_regression_points = [ 0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0 ];
        batt_regression_points = [ 0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0 ];
    },
    {
        monitor_id = "example_2";
        ac_regression_points = [ 0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0 ];
        batt_regression_points = [ 0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0 ];
    },
);
```

### Screenshots

_No response_

### Relevant log output

```console
error: A definition for option `services.clight.settings.monitor_override."[definition 1-entry 1]"' is not of type `signed integer or string or boolean or floating point number'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.63, NixOS, 26.05 (Yarara), 26.05.14234.f1e5c356f35d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nix-math, nixos-26.05, nixos-hardware, unstable"`
 - nixpkgs: `/nix/store/mxf1h9nsb4p0cxfq0jyfhnnpigh5wgcs-nixos-26.05/nixos`

### Notify maintainers

@eadwu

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
GitHub: https://github.com/NixOS/nixpkgs/issues/588808
