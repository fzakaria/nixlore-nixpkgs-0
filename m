From: "alexyao2015" <alexyao2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networking-interfaces: wlanInterfaces broken in 25.11
Date: Mon, 01 Dec 2025 04:13:51 +0000
Message-ID: <466730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466730
X-GitHub-Login: alexyao2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

It seems that the udev rules created by `networking.wlanInterfaces` can no longer be evaluated in 25.11. I now get this error whereas I didn't get it before.

```
/nix/store/888yp6lm219b9rw4dpg2sddmqinhhk23-udev-rules/99-zzz-40-wlanInterfaces.rules:3 Invalid ENV attribute. 'INTERFACE' cannot be set.
```

### Steps to reproduce

Attempt building using the `wlanInterfaces` config option. It seems like `ENV{INTERFACE}` is no longer allowed
```
networking.wlanInterfaces = {
  "wlan_station" = {
    device = "wlp2s0";
    mac = "00:00:00:00:00:00";
  };
};
```

### Expected behaviour

no error

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 25.05 (Warbler), 25.05.20251120.c58bc7f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/hr5pl7m833kkr0zv98iydy7mxyl10qld-source`


### Notify maintainers

@rnhmjoj 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/466730
