From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/formats.nix JSON to YAML conversion seems unable to produce literal block scalar values
Date: Thu, 27 Nov 2025 23:46:56 +0000
Message-ID: <465776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465776
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I am attempting to provide a multi-line string value for `virtualisation/incus.nix` and it doesn't appear to be possible for (nix ->)  JSON -> YAML conversion to generate a YAML literal block scalar value via the current `remarshal_0_17` that is used in `lib/formats.nix`.

This seems to be due to older versions of `remarshal` not supporting this, although [it is supported in v1.1.0](https://github.com/remarshal-project/remarshal/pull/59).

Incidentally, `yj` seamlessly converts a string containing newlines to the expected format - see https://github.com/NixOS/nixpkgs/pull/464514#issuecomment-3587484092.

### Steps to reproduce

```
~
at 12:25:16 bash  ➜ nix-shell -p remarshal_0_17

~ via ❄️  impure (shell)
at 12:27:16 bash  ➜ remarshal -if json -of yaml
[
  {
    "config": {
      "raw.qemu.conf": "[memory]\nmaxmem = \"10240M\""
    }
  }
]
- config:
    raw.qemu.conf: '[memory]

      maxmem = "10240M"'

~ via ❄️  impure (shell)
at 12:27:44 bash  ➜ remarshal -if json -of yaml
[
  {
    "config": {
      "raw.qemu.conf": "|\n[memory]\nmaxmem = \"10240M\""
    }
  }
]
- config:
    raw.qemu.conf: '|

      [memory]

      maxmem = "10240M"'
```

### Expected behaviour

A valid multi-line yaml value is returned when a value contains newlines.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```sh
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 25.05 (Warbler), 25.05.20251124.1c8ba8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-21.05.2478.a445f582988"`
 - channels(ash): `"home-manager-21.05, nixos-21.05-21.05.4726.530a53dcbc9"`
 - nixpkgs: `/nix/store/79nihxkkd2gix5y4ijf0zmyznx04lghn-source`
 ```

### Notify maintainers

The sole maintainer for both `formats.nix` and `remarshal` seems to be @mweinelt.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/465776
