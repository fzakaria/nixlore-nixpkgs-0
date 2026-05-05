From: "dodomorandi" <dodomorandi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php: gd extension not correctly handling cross-compilation
Date: Tue, 05 May 2026 14:11:39 +0000
Message-ID: <516876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516876
X-GitHub-Login: dodomorandi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The PHP-GD extension has an issue when trying to cross-compile the package. It's a known issue (see [php/php-src#14284](https://redirect.github.com/php/php-src/issues/14284) and [php/php-src#14901](https://redirect.github.com/php/php-src/pull/14901)).

The actual issue is _simply_ that when cross-compilation is detected, the functions in the `gd` library that are needed in order to make the extension work are set as _not detected_. This makes the gd extension practically useless when cross-compiled (without additional parameters).

### Steps to reproduce

With the following `flake.nix` (assuming the host is an `x86_64-linux` machine):
```
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  outputs =
    { self, nixpkgs }: nixpkgs.lib.nixosSystem {
      modules = [
        {
          nixpkgs.buildPlatform = "x86_64-linux";
          nixpkgs.hostPlatform = "riscv64-linux";
        }
      ];
    };
}
```

Then run:
```
nix build '.#pkgs.php.extensions.gd'
```

It is going to take a while because it's going to build the dependencies of `gd`. When finished, you can issue this:

```
nix build '.#pkgs.php.extensions.gd' --rebuild -L
```

In the log the following lines can be found:

```
php-gd-riscv64-unknown-linux-gnu> checking for working gdImageCreateFromPng in libgd... no
php-gd-riscv64-unknown-linux-gnu> checking for working gdImageCreateFromAvif in libgd... no
php-gd-riscv64-unknown-linux-gnu> checking for working gdImageCreateFromWebp in libgd... no
php-gd-riscv64-unknown-linux-gnu> checking for working gdImageCreateFromJpeg in libgd... no
php-gd-riscv64-unknown-linux-gnu> checking for working gdImageCreateFromXpm in libgd... no
php-gd-riscv64-unknown-linux-gnu> checking for working gdImageCreateFromBmp in libgd... no
php-gd-riscv64-unknown-linux-gnu> checking for working gdImageCreateFromTga in libgd... no
```

When trying to run the PHP inside a riscv64 machine, dumping the content of `gd_info()` in PHP returns the support for the different kind of images set to `false`.

### Expected behaviour

The functions in the `gd` should be detected and the `gd_info()` should return `true` for all the currently supported kind of images.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I am running `nix` on an Arch x86_64 machine (you can see it from the system metadata), but it should be irrelevant for the issue.

### System metadata

❯ nix run 'nixpkgs#nix-info' -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3-arch1-2, Arch Linux, noversion, rolling`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `not found`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/516876
