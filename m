From: "lschloetterer" <lschloetterer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pihole-ftl: lists are not removed when no longer in configuration.nix
Date: Wed, 01 Apr 2026 15:02:50 +0000
Message-ID: <505714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505714
X-GitHub-Login: lschloetterer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When defining multiple lists in `services.pihole-ftl.lists`, the setup script only tries to add these values to the pihole gravity db.
When you remove an entry from the lists array, it is not removed from pihole.

### Steps to reproduce

```nix
services.pihole-ftl = {
  enable = true;
  settings.dns.upstreams = [ "1.1.1.1" ];
  lists = [
    {
      url = "https://raw.githubusercontent.com/hagezi/dns-blocklists/main/adblock/pro.txt";
      type = "block";
      enabled = true;
      description = "test 1";
    }
    {
      url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts";
      type = "block";
      enabled = true;
      description = "test 2";
    }
  ];
};

services.pihole-web = {
  enable = true;
  ports = [ "80" ];
};
```

- `nixos-rebuild switch`
- Both lists are added to pihole
- Remove one entry from the lists array
- `nixos-rebuild switch`
- Ensure the setup script has run (it is not run automatically for some reason) `systemctl start pihole-ftl-setup.service`
- View the lists in the web ui


### Expected behaviour

After removing a list entry from my config, IT should be removed from pihole.
The setup script should query the lists from the pihole API, compare which lists are no longer in the config and send a delete request to the API.

(This could be a breaking change, as you can add lists via the web ui, so maybe this should be configurable. But I would see it as the "nix way" of setting up pihole)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.78, NixOS, 25.11 (Xantusia), 25.11.8352.107
cba9eb4a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/5zjwlkmj91jrdlj6xlx75xgndljdzwca-nixos-25.1
1/nixos`

### Notify maintainers

@averyvigolo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/505714
