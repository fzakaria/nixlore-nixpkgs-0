From: "JoePricey" <JoePricey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud: memories app requires further configuration for video hardware acceleration
Date: Tue, 28 Apr 2026 17:14:50 +0000
Message-ID: <514476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514476
X-GitHub-Login: JoePricey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

By default, the (phpfpm default) systemd Service directive `PrivateDevices = true` blocks access to `/dev/dri/renderD128`

### Steps to reproduce

With roughly:
```
  services = {
    nextcloud = {
      enable = true;
      package = pkgs.nextcloud33;
      extraApps = {
        inherit (config.services.nextcloud.package.packages.apps)
          memories
          ;
      };
    };
  };
```

Then visit ${domain}/settings/admin/memories and under "HW Acceleration" enable "Enable Acceleration with VA-API"

### Expected behaviour

Receiving the green success " VA-API device (/dev/dri/renderD128) is readable "

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I've solved this for myself with:

```
  users.users.nextcloud.extraGroups = [ "video" ];
  systemd.services.phpfpm-nextcloud.serviceConfig = {
    DeviceAllow = "/dev/dri/renderD128 rw";
    PrivateDevices = lib.mkForce false;
  };
```

but is this something I could/should PR into https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/nextcloud/packages/apps/memories.nix or https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/nextcloud.nix ?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-110-generic, NixOS, 25.11 (Xantusia), 25.11.20260425.a4bf066`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos-25.11.7702.48652e9d5aea"`
 - nixpkgs: `not found`


### Notify maintainers

@bachp @britter @dotlambda @Ma27 @provokateurin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/514476
