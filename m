From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/users-groups: users added to extraGroups even when enabled = false
Date: Fri, 18 Jul 2025 19:45:47 +0000
Message-ID: <426469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426469
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I've got a weird setup where I do most things with nixos modules. For example, here is a colleague's user module:

```
{
  config,
  lib,
  pkgs,
  ...
}:

{
  users.users.priyanka = {
    enable = lib.mkDefault false;
    isNormalUser = true;
    description = "priyanka";
    extraGroups = [
      "audio"
      "plugdev"
    ];
    packages = with pkgs; [ ];
  };
}
```

However, for some reason, this adds `priyanka` to `audio` and `plugdev`, even when `users.users.priyanka.enable = false`.

### Steps to reproduce

See above module

### Expected behaviour

Users are only added to /etc/groups if they are enabled

### Screenshots

_No response_

### Relevant log output

```console
❯ sudo grpck
group audio: no user priyanka
delete member 'priyanka'? y
group plugdev: no user priyanka
delete member 'priyanka'? y
grpck: the files have been updated
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.4, NixOS, 25.11 (Xantusia), 25.11.20250718.ad20a35`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.29.1`
 - nixpkgs: `/nix/store/h2bn031b0fj0ymv9v7bv5rcdjx58y2l9-source`

### Notify maintainers

No `meta.maintainers`. CC'ing last touchers / reviewers: @2xsaiko, @isabelroses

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
GitHub: https://github.com/NixOS/nixpkgs/issues/426469
