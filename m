From: "coryschwartz" <coryschwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: upower: fails to hibernate system under (default) strict systemd sandboxing
Date: Tue, 30 Sep 2025 21:40:26 +0000
Message-ID: <447589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447589
X-GitHub-Login: coryschwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Upower can be used to execute power actions when battery levels hit specified conditions. 

I was unable to get upower to hibernate the system until I edited the service file to remove sandboxing


### Steps to reproduce


1. Get Hibernation to work:
https://nixos.wiki/wiki/Hibernation

2. Setup upower to hibernate with critical power action
```
services = {
  upower = {
    enable = true;
    criticalPowerAction = "Hibernate";
  };
};
```

Ideally, this should be all that is required for hibernation to work correctly.

However, I found that the service did not in fact start on boot and I had to override the service target to get the service to start automatically.

3. Get Upower to automatically start on boot.

```
systemd = {
  services = {
    upower = {
      wantedBy = [ "graphical.target" ];
    };
  };
};
```

With this change in place, upower starts on boot, runs, and barfs out battery information onto the system dbus, just as expected.

Additionally, I found that it correctly reports the battery at "low" and "critical" levels as expected. It just doesn't do the action it's supposed to do. it doesn't hibernate. Policykit seems to be correct. Upower runs as the root user. 

I was scratching my head for a little while, when made a discovery that upower hibernation actually *does* work, if I stop the service and run it in the foreground in my terminal.

Which brings me to the final configuration I was required to make:

4. Remove sandboxing
```
  systemd = {
    services = {
      upower = {
        serviceConfig = {
          ProtectSystem = lib.mkForce "no";
          PrivateTmp = lib.mkForce false;
        };
        wantedBy = [ "graphical.target" ];
      };
    };
  };

```

This is as far as I've gone troubleshooting this.

Upower needs to talk to systemd logind to actually execute the hibernation so I suspect there is path that isn't writable that should be.

### Expected behaviour

it should hibernate when hibernate is set to be the power action.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

~: nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.05 (Warbler), 25.05.810541.5ed4e25ab58f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05, nixos-hardware"`
 - nixpkgs: `/nix/store/fkbbv22k6h5wsgdv4wq8afggb05rafsy-nixos-25.05/nixos`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/447589
