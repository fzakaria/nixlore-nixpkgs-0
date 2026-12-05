From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/geoclue: GeoIP lookup fails due to missing ip lookup method
Date: Sat, 05 Dec 2026 20:52:15 +0000
Message-ID: <598099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598099
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Location services using geoclue2 failed to determine my location when only wifi and IP methods were available (i.e. no GPS).

journalctl -xeu geoclue reported the following:

```
Dec 05 15:30:35 xxx systemd[1]: Starting Location Lookup Service...
░░ Subject: A start job for unit geoclue.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit geoclue.service has begun execution.
░░ 
░░ The job identifier is 11577.
Dec 05 15:30:35 xxx geoclue[12233]: Unknown IP source method '(null)', disabling source
```

The release notes for geoclue 2.8.0 indicate there is a new config section for ip-based lookup. The [nixos module default provider](https://github.com/NixOS/nixpkgs/blob/5e1f852ee9a5548e5e97828f897258078d707c85/nixos/modules/services/desktops/geoclue2.nix#L188) appears to use the "ichnea" method, and adding the following to my nixos config restored location services for my system:

```
  services.automatic-timezoned.enable = config.services.xserver.enable;
  location.provider = "geoclue2";
  services.geoclue2 = {
    enable = true;
    enableDemoAgent = true;
  };
  environment.etc."geoclue/conf.d/99-ip.conf" = lib.mkIf config.services.geoclue2.enable {
    text = ''
      [ip]
      enable=true
      method=ichnaea
    '';
  };
```

### Steps to reproduce

Execute `/nix/store/7kr3wshnibar8l3wgr2bn01m565v0jgn-geoclue-2.8.2/libexec/geoclue-2.0/demos/where-am-i -t 1`

No location is returned, the command times out with exit code 0.

### Expected behaviour

```
/nix/store/7kr3wshnibar8l3wgr2bn01m565v0jgn-geoclue-2.8.2/libexec/geoclue-2.0/demos/where-am-i -t 1
Client object: /org/freedesktop/GeoClue2/Client/3

New location:
Latitude:    xxxx°
Longitude:   xxxx°
Accuracy:    xxxx meters
Description: GeoIP (ichnaea)
Timestamp:   xxxx
```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Google AI search was used in the diagnosing of this issue. No prose in this issue is AI-generated.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.7, NixOS, 27.05 (Axolotl), 27.05.20261201.c555305`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/59pnz1gpkii5dk7yqicznp9b4rxcnp63-source`

### Notify maintainers

@NixOS/pantheon 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/598099
