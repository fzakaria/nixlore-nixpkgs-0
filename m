From: "dehnert" <dehnert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/salt: Support Salt extensions
Date: Sun, 06 Dec 2026 08:27:51 +0000
Message-ID: <598250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598250
X-GitHub-Login: dehnert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

NixOS 26.11 updated to Salt 3008, which removed [a huge number of previously built-in modules](https://saltproject.io/blog/the-great-salt-module-migration/). Many of them migrated to [optional extensions](https://github.com/salt-extensions/), which means that many Salt users upgrading to NixOS 26.11 will presumably be looking for a way to install extensions.

The [normal Salt way to do this](https://salt-extensions.github.io/saltext-vault/topics/installation.html) would be with a Salt snippet like:
```
Install Salt Vault extension:
  pip.installed:
    - name: saltext-vault
```

However, NixOS doesn't support this (Salt reports "could not find a `pip` binary") and in general a writable Salt install doesn't feel especially NixOSy.

Packaging a Salt extension for nixpkgs seems to be reasonably straightforward -- they're generally already available with pip, and there's plenty of examples of packaging things from PyPI -- but installing them alongside Salt seems harder. In particular, at least `saltext.vault` depends on Salt to build, but Salt also includes the `salt-minion` and `salt-call` binaries that would need to reference the extension, so trying to do this as-is produces a circular dependency.

One workaround that seems to work is to add something like:
```
systemd.services.salt-minion = {
  environment.PYTHONPATH = "${pkgs.saltext-vault}/lib/python3.14/site-packages/";
}
```

This is an awkwardly-different approach to adding a new Python library to Salt than is used by the other dependencies (which are instead listed in the `salt-minion` wrapper script), and also any other service that uses e.g. `salt-call` needs to be updated as well, but it basically works.

My inclination is that longer term the package should grow a withExtensions function (like `python3.withPackages`) and an associated `services.salt.package` option, and/or the module should grow a `plugins` option (as with [Keycloak](https://search.nixos.org/options?query=services.keycloak.plugins)), along with some documentation of how to use them. To make this work seems like it would probably require splitting the `salt` package into a library that extensions can depend on and a separate package that exports appropriate `salt-minion`, `salt-call`, etc. wrappers.

### Steps to reproduce

Add
```
Install Salt Vault extension:
  pip.installed:
    - name: saltext-vault
```
to a Salt state.

Get:
```
----------
          ID: install Salt Vault extension
    Function: pip.installed
        Name: saltext-vault
      Result: False
     Comment: Error installing 'saltext-vault': Could not find a `pip` binary
     Started: 03:23:58.580154
    Duration: 35.208 ms
     Changes:   
----------
```

### Expected behaviour

`saltext-vault` is installed

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

(I'm potentially willing to take a shot at putting together a PR, but my nixpkgs knowledge is pretty limited so I'm not sure what the right approach is or what similar situations would be good to match, and I'd appreciate some guidance before getting started.)

The nixpkgs 26.11 release notes should possibly mention that Salt was updated to 3008 and many modules went away; I'm not sure if those are frozen now that the release has happened. I can also potentially write some text.

### System metadata

```
# nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (16.7 KiB download, 60.0 KiB unpacked):
  /nix/store/b3yx80389pp7i2f7qpl0yiqgxhj8saj3-stdenv-linux
copying path '/nix/store/b3yx80389pp7i2f7qpl0yiqgxhj8saj3-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.11 (Zokor), 26.11.937.dd3cfcafd316`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.11"`
 - nixpkgs: `/nix/store/13yr0nvhaqg4ary9wc90xd2vkdn7ms7y-nixos-26.11/nixos`
```

### Notify maintainers

@dotlambda 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/598250
