From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bombsquad: no icon
Date: Mon, 09 Feb 2026 12:27:31 +0000
Message-ID: <488709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488709
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

no icon, see screenshot

### Steps to reproduce

add to system. open kde plasma

### Expected behaviour

icon

### Screenshots

https://github.com/user-attachments/assets/ca98b487-07c3-44ad-9725-8a320c8d9e9e

### Relevant log output
```console

```
### Additional context
the package is not directly added to the system. I applied wrapper for nvidia gpu offloading: `(cleanPkg (offloadPkg bombsquad))`
```
  osConfig = config;
  cleanPkg = wrapPkg "clean" "--inherit-argv0 --unset LD_PRELOAD";
  wrapPkg =
    suffix: args: pkg:
    pkgs.symlinkJoin (
      lib.filterAttrs (_: v: v != null) {
        pname = pkg.pname or null;
        version = pkg.version or null;
        meta = lib.filterAttrs (_: v: v != null) {
          priority = pkg.meta.priority or null;
          mainProgram = pkg.meta.mainProgram or null;
        };
        name = "${pkg.name}-${suffix}";
        paths = [ pkg ];
        nativeBuildInputs = [ pkgs.makeBinaryWrapper ];
        postBuild = ''
          for program in "${pkg}/bin/"*; do
            if [[ -f "$program" && -x "$program" ]]; then
              rm "$out/bin/$(basename "$program")"
              makeWrapper "$program" "$out/bin/$(basename "$program")" ${
                builtins.replaceStrings [ "\n" ] [ " " ] args
              }
            fi
          done
          if [ -d "$out/share/dbus-1/services" ]; then
            rm -fr "$out/share/dbus-1/services"/*
            cp --force --dereference --recursive "${pkg}/share/dbus-1/services/"* "$out/share/dbus-1/services/"
            substituteInPlace $out/share/dbus-1/services/*.service \
              --replace ${pkg}/bin $out/bin
          fi
        '';
      }
    );
  offloadPkg =
    pkg:
    if (!(osConfig.hardware.nvidia.enabled && osConfig.hardware.nvidia.prime.offload.enable)) then
      pkg
    else
      wrapPkg "offloaded" ''
        --inherit-argv0 
        --set __NV_PRIME_RENDER_OFFLOAD 1 
        --set __NV_PRIME_RENDER_OFFLOAD_PROVIDER NVIDIA-G0 
        --set __GLX_VENDOR_LIBRARY_NAME nvidia 
        --set __VK_LAYER_NV_optimus NVIDIA_only'' pkg;
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9-cachyos, NixOS, 26.05 (Yarara), 26.05.20260208.d6c7193`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/m2v8rrpxs9j5c0bqkd4hjrjnz6rmkfry-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/iy6ydn582qgi9zqadqlijci1airab53y-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/v4kjll23g0pwrd5jhgd7j4018scg44v1-baloo-6.22.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ns9ird7j1kbvjlz2fv2xsrkk8n9y0dsi-lix-2.93.3/share`
 - nixpkgs: `/nix/store/gnf2ayqhb31qvgh1s9mg3aqaj9378cg7-source`

### Notify maintainers

@SyedAhkam @coffeeispower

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
GitHub: https://github.com/NixOS/nixpkgs/issues/488709
