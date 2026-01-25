From: "SpriteOvO" <SpriteOvO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: borgmatic: `repositories` option should be more relaxed
Date: Sun, 25 Jan 2026 11:01:06 +0000
Message-ID: <483610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483610
X-GitHub-Login: SpriteOvO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

According to [`borgmatic`'s documentation](https://torsion.org/borgmatic/reference/configuration/):

- `repositories.label` should be optional.
- In addition to `repositories.{label,path}`, other options should also be configurable.

### Steps to reproduce

NixOS rejects the following `.nix` configuration:

```nix
services.borgmatic = {
  enable = true;
  settings = {
    # ...
    repositories = [
      {
        # label = "XXXX"; # rejects unspecified
        path = "...";
        encryption = "repokey"; # rejects option
        make_parent_directories = true; # rejects option
      }
    ];
    # ...
  };
};
```

### Expected behaviour

The above `.nix` configuration should be accepted and generate the correct `borgmatic` configuration file.

### Screenshots

_No response_

### Relevant log output

```console
error: The option `services.borgmatic.settings.repositories."[definition 1-entry 1]".encryption' does not exist. Definition values:
- In `/etc/nixos/configuration.nix': "repokey"
error: The option `services.borgmatic.settings.repositories."[definition 1-entry 1]".make_parent_directories' does not exist. Definition values:
- In `/etc/nixos/configuration.nix': true
error: The option `services.borgmatic.settings.repositories."[definition 1-entry 1]".label' was accessed but has no value defined. Try setting the option.
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.11 (Xantusia), 25.11pre843752.d74de548348c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05, nixpkgs"`
 - nixpkgs: `/nix/store/6jiy1mb7xwjmsja4m03jn87jbpg3gix2-nixpkgs/nixpkgs`
```

### Notify maintainers

@imlonghao @x123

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
GitHub: https://github.com/NixOS/nixpkgs/issues/483610
