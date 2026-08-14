From: "jfmartin" <jfmartin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: extra-container: failed to create container with error option 'environment.variables' does not exist
Date: Fri, 14 Aug 2026 12:08:52 +0000
Message-ID: <552633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552633
X-GitHub-Login: jfmartin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`extra-container create` failed with the error message :
```
Building containers...
error:
       … while evaluating the attribute 'config.system.build.etc'
         at /nix/store/f9r5519g4jvbkbvmbwnryhacg7vblsir-source/lib/modules.nix:401:9:
          400|         options = checked options;
          401|         config = checked (removeAttrs config [ "_module" ]);
             |         ^
          402|         _module = checked (config._module);

       … while calling the 'seq' builtin
         at /nix/store/f9r5519g4jvbkbvmbwnryhacg7vblsir-source/lib/modules.nix:401:18:
          400|         options = checked options;
          401|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          402|         _module = checked (config._module);

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `environment.variables' does not exist. Definition values:
       - In `/nix/store/f9r5519g4jvbkbvmbwnryhacg7vblsir-source/nixos/modules/system/boot/systemd.nix':
           {
             SYSTEMD_XKB_DIRECTORY = "/etc/X11/xkb";
           }

       Did you mean `environment.etc' or `environment.systemPackages'?
```

Fail with my file and the examples from the extra-container README

The package was installed in my configuration.nix with `programs.extra-container.enable = true;`

### Steps to reproduce

use extra-container create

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
 - host os: `Linux 7.1.8, NixOS, 26.11 (Zokor), 26.11.20260812.867dcbc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/62kq5xw2xr0n2ynav6ayx96nbjqbclsm-nixpkgs/nixpkgs`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/552633
