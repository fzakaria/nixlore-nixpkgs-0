From: "waynevanson" <waynevanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitwig-studio: wrapped package not respecting overrides
Date: Fri, 26 Sep 2025 03:57:03 +0000
Message-ID: <446226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446226
X-GitHub-Login: waynevanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When overriding the `version` and `src` of `bitwig-studio`, it ignores it at runtime and uses the default version and source instead.

### Steps to reproduce

1. Create a new version of bitwig studio.
```nix
bitwig' = pkgs.bitwig-studio.overrideAttrs {
  version = "5.0.11";
  src = pkgs.fetchurl {
    name = "bitwig-studio-${version}.deb";
    url = "https://downloads.bitwig.com/${version}/bitwig-studio-${version}.deb";
    hash = "sha256-c9bRWVWCC9hLxmko6EHgxgmghrxskJP4PQf3ld2BHoY=";
  };
};
```
2. Consume it and run it.
3. Click run as demo (unless you have a key).
4. Click the Bitwig icon at the top, then "help" then "about" to show the version number.
5. Expect to see the latest from nixpkgs rather than the overridden version.

### Expected behaviour

Providing the above configuration should show the overriden version in the source.

### Screenshots

Using the steps provided above:

1a. Licenses popup, since the license I have doesn't work for this up to date version.

https://github.com/user-attachments/assets/2bdaaaa8-19f7-4302-9680-ab33ac3f2d7c

1b. The version.

https://github.com/user-attachments/assets/7ee2b43d-b836-4905-8ed7-b7f293d60685

Using the correct configuration (see Additional context)

2a. (No activation screen)

2b. The version.

https://github.com/user-attachments/assets/85d31a68-0825-4061-b6b2-064e87038432

### Relevant log output
```console

```
### Additional context

This is what I would've thought I could do.
```nix
bitwig' = pkgs.bitwig-studio.overrideAttrs {
  version = "5.0.11";
  src = pkgs.fetchurl {
    name = "bitwig-studio-${version}.deb";
    url = "https://downloads.bitwig.com/${version}/bitwig-studio-${version}.deb";
    hash = "sha256-c9bRWVWCC9hLxmko6EHgxgmghrxskJP4PQf3ld2BHoY=";
  };
};
```
This is the only way I have discovered to get the correct version, which implies that the unwrapped derivation is not parameterised.
```nix

bitwig' = pkgs.callPackage (pkgs.path + "/pkgs/applications/audio/bitwig-studio/bitwig-wrapper.nix") {
  bitwig-studio-unwrapped = pkgs.bitwig-studio5-unwrapped.overrideAttrs rec {
    version = "5.0.11";
    src = pkgs.fetchurl {
      name = "bitwig-studio-${version}.deb";
      url = "https://downloads.bitwig.com/${version}/bitwig-studio-${version}.deb";
      hash = "sha256-c9bRWVWCC9hLxmko6EHgxgmghrxskJP4PQf3ld2BHoY=";
    };
  };
};
```
If I understand correctly, there's no attribute to override.

https://github.com/NixOS/nixpkgs/blob/45019987d0ca27958fea70255685a409dd982bec/pkgs/applications/audio/bitwig-studio/bitwig-wrapper.nix

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.05 (Warbler), 25.05.20250923.d1d8831`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/8f82n9hqi52fk1i2fvznh4qd85a4g595-source`

### Notify maintainers

@bfortz
@michalrus
@mrVanDalo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/446226
