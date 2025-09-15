From: "justinhschaaf" <justinhschaaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/limine: latest generation not set as default boot option when built with profile name
Date: Mon, 15 Sep 2025 00:36:57 +0000
Message-ID: <443031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443031
X-GitHub-Login: justinhschaaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When the system is rebuilt with a profile name defined, it is not set as the default boot option in the Limine bootloader. Instead, the latest generation under the "default" profile is still set as the default option despite being older than the latest generation with a profile name.

### Steps to reproduce

1. Set `boot.loader.limine.enable` to `true` in your system config and disable any other bootloaders.
2. Rebuild the system with `nixos-rebuild` to install the bootloader.
3. Rebuild the system with `nixos-rebuild` and set the `--profile-name` option (e.g. `--profile-name example`).
4. Restart the system. The generation created in step 2 will be selected (under "NixOS default profile") instead of the newer generation from step 3 (under "NixOS profile 'example'").

### Expected behaviour

The latest generation, no matter the profile it was built with, should be the default boot option.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

- My config automatically pulls the latest version of itself and rebuilds the system using [comin](https://github.com/nlewo/comin), categorizing all of these generations under the "comin" profile. Without manually selecting the latest generation built under this profile, my system would boot by default into an outdated version.
- This is not an issue on other bootloaders (specifically GRUB). While the default boot option for GRUB is simply titled "NixOS", it correctly boots into the latest generation even if it was built with a profile name set.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.43-hardened1, NixOS, 25.11 (Xantusia), 25.11.20250902.d0fc308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.11.1) 2.31.1`
 - nixpkgs: `/nix/store/4bdm5fcwix168v4l6rr9p7a9iafgp6zs-source`

### Notify maintainers

@johnrtitor @lzcunt @phip1611 @Prince213 @programmerlexi @surfaceflinger 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/443031
