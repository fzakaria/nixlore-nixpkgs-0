From: "vladimirzb" <vladimirzb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nixos-generate-config: emits Docker overlay mounts without required layer options
Date: Mon, 16 Nov 2026 02:54:58 +0000
Message-ID: <588860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588860
X-GitHub-Login: vladimirzb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Running `nixos-generate-config --show-hardware-config` while Docker containers were running generated `fileSystems` declarations for Docker overlay mounts without the options needed to recreate them.

For example:

```nix
fileSystems."/var/lib/docker/rootfs/overlayfs/c987c35482e1bfd65d751b59155a644fdf85128af22d9e72807f081df0fc06ae" =
  { device = "overlay";
    fsType = "overlay";
  };
```

This declaration contains no layer directories, such as `lowerdir`.

My custom setup script saved the generated output into the host’s `hardware-configuration.nix` and rebuilt the system. After rebooting, overlay mounts failed and the machine entered emergency mode.

### Steps to reproduce

1. On an affected NixOS host, have Docker containers running with overlay mounts visible to the host. In my case, these were beneath `/var/lib/docker/rootfs/overlayfs/`.
2. Run:

   ```bash
   sudo nixos-generate-config --show-hardware-config
   ```

3. Inspect the output. Overlay filesystem declarations are emitted without the layer options needed to recreate those mounts.

Generating and inspecting the output is sufficient to observe the incomplete declarations; applying it and rebooting is unnecessary.

### Expected behaviour

The generator should emit sufficient configuration for supported overlay mounts, or omit unsupported mounts with a clear warning that manual configuration is required.

Overlay filesystems require underlying layer directories; `device = "overlay"` alone does not identify them. [Linux OverlayFS documentation](https://docs.kernel.org/filesystems/overlayfs.html#directories).

There is already a similar precedent: for filesystem types `fuse` and `fuseblk`, the generator prints a warning and skips generating the declaration. [Existing implementation](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/tools/nixos-generate-config.pl).

The existing warning is:

```text
warning: don't know how to emit ‘fileSystem’ option for FUSE filesystem ‘$mountPoint’
```

Could overlay mounts receive similar handling when the generator cannot produce a complete declaration? For container-managed runtime mounts, could they be omitted so their creation remains the container runtime’s responsibility?


### Screenshots

_No response_

### Relevant log output

```console
[DEPEND] Dependency failed for Local File Systems.
[FAILED] Failed to mount /var/lib/docker/rootfs/overlayfs/…
[ OK ] Reached target Emergency Mode.
```

### Additional context

Mount identifiers in the log excerpt have been shortened.

The generated configuration also included Docker volume bind mounts beneath `/var/lib/docker/volumes/`.

Removing only the generated Docker filesystem declarations, rebuilding the boot configuration, and rebooting restored normal boot. Real disk mounts and swap configuration were preserved. No Docker data or volumes were deleted.

The custom script automatically applied the generated output. The generator issue reported here is specifically that its output included incomplete overlay declarations.

Related reports:

- [#33028](https://github.com/NixOS/nixpkgs/issues/33028): omitted filesystem mount options.
- [#146177](https://github.com/NixOS/nixpkgs/issues/146177): mount options not preserved by the generator.
- [NixOS Discourse thread](https://discourse.nixos.org/t/docker-switch-overlay-overlay2-fs-lead-to-emergency-console/29217): the same incomplete Docker overlay declaration, emergency boot, and recovery by removing the declaration.

No exact GitHub duplicate was identified in the searches performed.

**AI assistance:** ChatGPT/Codex assisted with drafting this report and researching the technical explanation. The observations, configuration excerpt, logs, and metadata are from my machine.


### System metadata

These versions were collected after updating and successfully rebuilding.
Versions at the time of the original incident are unknown.

- **NixOS:** `26.11.20261111.d4f25a3 (Zokor)`
- **Nixpkgs revision:** `d4f25a3e562008648d45bcf2d70bcc7422cad84e`
- **Kernel:** `6.18.63`
- **Architecture:** `x86_64`
- **Nix:** `2.35.6`
- **Docker server:** `29.9.2`
- **Docker storage driver:** `overlayfs`

- system: `"x86_64-linux"`
- host os: `Linux 6.18.63, NixOS, 26.11 (Zokor), 26.11.20261111.d4f25a3`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.35.6`
- channels(root): `"nixos-26.05, opencode-unstable"`
- nixpkgs: `/nix/store/yxkqzvl5bf7knrh55lbl5xjxksq6ydmp-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/588860
