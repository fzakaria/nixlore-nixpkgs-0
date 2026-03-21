From: "tones111" <tones111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cosmic-settings-daemon: can't build due to duplicate git source
Date: Sat, 21 Mar 2026 16:17:31 +0000
Message-ID: <501981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501981
X-GitHub-Login: tones111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Attempting to `nixos-rebuild build` produces an error while building `cosmic-settings-daemon-1.0.8.drv`.

```
error: Cannot build '/nix/store/anljrdxq4kgcrr6qk08y5pyajc4h63hp-cosmic-settings-daemon-1.0.8.drv'.
       Reason: builder failed with exit code 101.

...

       > error: source `original-source-git-5` defines source https://github.com/pop-os/dbus-settings-bindings, but that source is already defined by `original-source-git-7`
       > note: Sources are not allowed to be defined multiple times.
```

### Steps to reproduce

`nixos-rebuild build`

### Expected behaviour

The build completes without errors.

### Screenshots

_No response_

### Relevant log output

```console
Attempting to `nixos-rebuild build` produces the following error:

error: Cannot build '/nix/store/anljrdxq4kgcrr6qk08y5pyajc4h63hp-cosmic-settings-daemon-1.0.8.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/g6n9fbyk2yggnilnq8dllv75wmyb4npi-cosmic-settings-daemon-1.0.8
       Last 17 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/kqw0j2nr3pmgjzy6kg836wi1bniscm0q-source
       > source root is source
       > Executing cargoSetupPostUnpackHook
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/source/Cargo.lock and /build/cosmic-settings-daemon-1.0.8-vendor/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Executing cargoBuildHook
       > cargoBuildHook flags: -j 8 --target x86_64-unknown-linux-gnu --offline --profile release
       > warning: /build/source/Cargo.toml: unused manifest key: dependencies.cosmic-theme.export
       > error: source `original-source-git-5` defines source https://github.com/pop-os/dbus-settings-bindings, but that source is already defined by `original-source-git-7`
       > note: Sources are not allowed to be defined multiple times.
       For full logs, run:
         nix log /nix/store/anljrdxq4kgcrr6qk08y5pyajc4h63hp-cosmic-settings-daemon-1.0.8.drv
```

### Additional context

My NixOS configuration had been working fine and the only change was running `nix flake update`. I'm enabling cosmic with
```
  services = {
    displayManager.cosmic-greeter.enable = true;
    desktopManager.cosmic.enable = true;
  };
```

Since the error mentions duplicate git sources, it's probably worth noting I build git with gui support
```
    programs.git = {
      enable = true;
      package = pkgs.git.override { guiSupport = true; };
      prompt.enable = true;
    };
```

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13, NixOS, 26.05 (Yarara), 26.05.20260222.aaf43e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/lzlad3lryg3a6hh16r2fgw6lswyc2mh9-source`
```

### Notify maintainers

@alyssais @nyabinary @HeitorAugustoLN @Pandapip1 @a-kenji @ahoneybun @drakon64 @michaelBelsanti @thefossguy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/501981
