From: "PolarizedIons" <PolarizedIons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapOBS: Fails to build
Date: Sat, 22 Aug 2026 13:18:14 +0000
Message-ID: <555398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555398
X-GitHub-Login: PolarizedIons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When attempting to do a nixos-rebuild with pkgs.wrapOBS I get the error: 
```
rm: cannot remove '/nix/store/ya9lymp8w0j2x4knsrhn57bw2kkdn4s4-wrapped-wrapped-obs-studio-32.1.2/share/obs/obs-plugins': No such file or directory
```

This can be seen in the package definition here: https://github.com/NixOS/nixpkgs/blob/f2b69d1cc3febc50af6446ea63efdbee1ad52b18/pkgs/applications/video/obs-studio/wrapper.nix#L40

### Steps to reproduce

This is reproducible with zero plugins in the list, just kept them in this example for completeness.

```nix
programs.obs-studio = {
      enable = true;
      package = (
        pkgs.wrapOBS {
          plugins = with pkgs.obs-studio-plugins; [
            wlrobs
            obs-backgroundremoval
            obs-pipewire-audio-capture
            obs-vaapi # AMD hardware acceleration
            obs-gstreamer
            obs-vkcapture
            obs-move-transition
            obs-3d-effect
          ];
        }
      );
    };
```

Config I used (has some extra fluff, but is identical nix-wise): https://github.com/PolarizedIons/nixos-config/blob/1337c73e535b8f8aa45e323e2b4fd5fce1fe8aa6/modules/features/obs/default.nix


### Expected behaviour

Should be able to build :)

### Screenshots

_No response_

### Relevant log output

```console
sudo nixos-rebuild --flake . switch
error: Cannot build '/nix/store/kzpaj2939dpsyvx0fmvirinc1918mxp3-wrapped-wrapped-obs-studio-32.1.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/ya9lymp8w0j2x4knsrhn57bw2kkdn4s4-wrapped-wrapped-obs-studio-32.1.2
       Last 1 log lines:
       > rm: cannot remove '/nix/store/ya9lymp8w0j2x4knsrhn57bw2kkdn4s4-wrapped-wrapped-obs-studio-32.1.2/share/obs/obs-plugins': No such file or directory
       For full logs, run:
         nix log /nix/store/kzpaj2939dpsyvx0fmvirinc1918mxp3-wrapped-wrapped-obs-studio-32.1.2.drv
error: Cannot build '/nix/store/9adgpazr0wna11wfyrxrd98bvjwxmww6-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xn5xmqpxklalw7js4gjzrqf41m5yg8fs-system-path
error: Cannot build '/nix/store/v1pc9kfrq968mwv3hp2vv8c26rjymy1d-nixos-system-aegis-26.11.20260813.0e251e2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8807dlx3cwd7y12mbj5x0671r4cqlv0w-nixos-system-aegis-26.11.20260813.0e251e2
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."aegis".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

I've managed to get a work-around:
```nix
(pkgs.wrapOBS {
        plugins = with pkgs.obs-studio-plugins; [
          wlrobs
          obs-backgroundremoval
          obs-pipewire-audio-capture
          obs-vaapi # AMD hardware acceleration
          obs-gstreamer
          obs-vkcapture
          obs-move-transition
          obs-3d-effect
        ];
      }).overrideAttrs
        (oldAttrs: {
          buildCommand =
            builtins.replaceStrings [ "rm -r $out/share/obs/obs-plugins" "echo" ] [ "" "# echo" ]
              oldAttrs.buildCommand;
        });
```

This removes the `rm` call, as well as the `echo` below it (since that gives a permission error: `/build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 13: /nix/store/3k688c71n9rhs1d4738s0nlqlh9gddv6-wrapped-wrapped-obs-studio-32.1.2/share/obs/obs-plugins-README: Permission denied`)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8, NixOS, 26.11 (Zokor), 26.11.20260813.0e251e2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/31w94yhfpllma9jnlgavjkzsfs548ijx-source`

### Notify maintainers

@jb55 @materusPL @fpletz 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/555398
