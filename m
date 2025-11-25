From: "max107" <max107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ovn - awk: command not found
Date: Tue, 25 Nov 2025 06:49:35 +0000
Message-ID: <464825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464825
X-GitHub-Login: max107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

ovn-northd:

```
ovn-25.03.1/share/ovn/scripts/ovn-lib: line 167: awk: command not found
```

### Steps to reproduce

install ovn and start ovn-northd
```
  systemd.services = {
    ovn-central = {
      enable = true;
      description = "Open Virtual Network central components";
      after = [ "network.target" ];
      wants = [
        "ovn-northd.service"
        "ovn-ovsdb-server-sb.service"
        "ovn-ovsdb-server-nb.service"
      ];
      unitConfig = {
      };
      serviceConfig = {
        Type = "oneshot";
        ExecStart = "/run/current-system/sw/bin/true";
        ExecStop = "/run/current-system/sw/bin/true";
        RemainAfterExit = "yes";
      };
      wantedBy = [ "multi-user.target" ];
    };

    ovn-northd = {
      enable = true;
      description = "Open Virtual Network central control daemon";
      after = [
        "network.target"
        "ovn-nb-ovsdb.service"
        "ovn-sb-ovsdb.service"
      ];
      partOf = [ "ovn-central.service" ];
      unitConfig = {
        DefaultDependencies = "no";
      };
      serviceConfig = {
        Type = "forking";
        ExecStart = "${pkgs.ovn}/share/ovn/scripts/ovn-ctl start_northd --ovn-manage-ovsdb=no --no-monitor";
        ExecStop = "${pkgs.ovn}/share/ovn/scripts/ovn-ctl stop_northd --no-monitor";
        Restart = "on-failure";
        LimitNOFILE = "65535";
        TimeoutStopSec = "15";
      };
    };
  };
```

### Expected behaviour

no err

### Screenshots

_No response_

### Relevant log output

```console
[1]: Stopping Open Virtual Network central control daemon...
ovn-ctl[32346]: /nix/store/prpip2bkpd0v71x8wbsm09xjv4w1m7a7-ovn-25.03.1/share/ovn/scripts/ovn-lib: line 167: awk: command not found
ovn-ctl[32348]: /nix/store/prpip2bkpd0v71x8wbsm09xjv4w1m7a7-ovn-25.03.1/share/openvswitch/scripts/ovs-lib: line 150: awk: command not found
ovn-ctl[32331]: Killing ovn-northd (32128).
ovn-ctl[32331]: ovnnb_db is not running.
ovn-ctl[32331]: ovnsb_db is not running.
systemd[1]: ovn-northd.service: Deactivated successfully.
systemd[1]: Stopped Open Virtual Network central control daemon.
systemd[1]: Starting Open Virtual Network central control daemon...
ovn-ctl[32351]: Starting ovn-northd.
systemd[1]: Started Open Virtual Network central control daemon.
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.05 (Warbler), 25.05.813095.1c8ba8d3f763`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/abqqznkscq7d2b1y49x4al0pzc7xif6f-nixos-25.05/nixos`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/464825
