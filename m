From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: steam-fhsenv-rootfs
Date: Thu, 12 Mar 2026 13:27:15 +0000
Message-ID: <499263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499263
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. put
  ```
  {
   nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
     "steam"
   ];

  programs.steam = {
    enable = true;
  };
  ```
  into nixos config
2. nixos-rebuild switch

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
structuredAttrs is enabled
Error: When symlinking /nix/store/1a87p5abllyxmx7bjc1pxgb6a2rv8l2v-openjdk-minimal-jre-21.0.10+7/lib/modules to /nix/store/rl7r01x3fa2y9inrh5jr2fmrfdkjr5na-steam-1.0.0.85-fhsenv-rootfs/usr/lib64/modules

Caused by:
    File exists (os error 17)
```

### Additional context

I was able to build this package just a few weeks ago on nixos-unstable, i don't understand why it doesn't build anymore as there was no change in `pkgs/by-name/st/steam-unwrapped/package.nix`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13, NixOS, 26.05 (Yarara), 26.05.20260223.2fc6539`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/wpr3cbq6kshrzggq3acdb78mm9cyfv05-source`

### Notify maintainers

@Atemu 
@K900 
@mkg20001 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499263
