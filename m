From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linux
Date: Thu, 28 Aug 2025 05:47:18 +0000
Message-ID: <437788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437788
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Apply #420959 to make sure not to run into #388309 instead
2. Copy nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
3. In the copy, set `nixpkgs.hostPlatform.system = "i686-linux";`
4. cd nixos
5. Build it: `time nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-minimal-i686.nix --cores 1 default.nix`
6. `error: option not set correctly: HIGHMEM4G (wanted 'y', got 'n')`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
GOT: # configuration written to .config
GOT: #
GOT: make[1]: Leaving directory '/build/linux-6.12.43/build'
GOT: make: Leaving directory '/build/linux-6.12.43'
warning: unused option: ACPI_FPDT
warning: unused option: ACPI_HMAT
error: option not set correctly: HIGHMEM4G (wanted 'y', got 'n')
warning: unused option: KEXEC_FILE
warning: unused option: NUMA
warning: unused option: NUMA_BALANCING
warning: unused option: POWER_RESET_GPIO
warning: unused option: POWER_RESET_GPIO_RESTART
warning: unused option: RCU_LAZY
warning: unused option: SWIOTLB_XEN
warning: unused option: XEN_BALLOON_MEMORY_HOTPLUG
warning: unused option: XEN_DOM0
warning: unused option: XEN_EFI
warning: unused option: XEN_HAVE_PVMMU
warning: unused option: XEN_MCE_LOG
error: builder for '/nix/store/j5c76xwfpn1k7q4znl48mzyr2z7r11mk-linux-config-6.12.43.drv' failed with exit code 255
error: 1 dependencies of derivation '/nix/store/b3sqmvzvavadalhfx0mdji8my1ga8v0y-linux-6.12.43.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qb8md49kc6y1667hfbyp8490p41k6jbd-nixos-minimal-25.11pre-git-i686-linux.iso.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.808864.4e7667a90c16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/ni35blvk3ig9cds6d07s6xnf8d2wrjy4-nixos-25.05/nixos`

### Notify maintainers

@thoughtpolice @TredwellGit @K900 @Ma27 @NeQuissimus @alyssais

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/437788
