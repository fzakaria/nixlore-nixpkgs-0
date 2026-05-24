From: "9p4" <9p4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steelix: No themes are packaged
Date: Sun, 24 May 2026 03:19:18 +0000
Message-ID: <523527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523527
X-GitHub-Login: 9p4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Themes are not packaged, since it does not use the HELIX_DEFAULT_RUNTIME directory.

### Steps to reproduce

1. Build the package and use it
2. Set your theme: `:theme material_oceanic`

### Expected behaviour

I expected the themes to load

### Screenshots

_No response_

### Relevant log output

_No response_

### Additional context

To fix, make the build script more similar to the helix-unwrapped package. I've made an overlay that fixes this issue in the meantime:

```nix
    steelix = prev.steelix.overrideAttrs (oldAttrs: {
      outputs = prev.helix-unwrapped.outputs;
      postPatch = prev.helix-unwrapped.postPatch;
      postBuild = prev.helix-unwrapped.postBuild;
      postInstall = prev.helix-unwrapped.postInstall;
      nativeBuildInputs = prev.helix-unwrapped.nativeBuildInputs;

      env = {
        HELIX_DISABLE_AUTO_GRAMMAR_BUILD = "1";
        HELIX_DEFAULT_RUNTIME =
          let
            defaultRuntimeDir = final.runCommand "helix-default-runtime" { } ''
              cp -r --no-preserve=mode ${oldAttrs.src}/runtime $out
              rm -rf $out/grammars $out/queries
            '';

          in
          defaultRuntimeDir;
      };
    });
```

This will also fix the docs not being packaged. The helix package should be overridden to use this package for proper language support:

```nix
    helix = prev.helix.override {
      helix-unwrapped = final.steelix;
    };
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.8, NixOS, 26.05 (Yarara), 26.05.20260523.2991645`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev-pre20260523-dev_e5ca862
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/username/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/username/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/username/etc/xdg/nix/nix.conf:/home/username/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/username/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/username/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/dnxq0hijvj0pn7l660yw42k3l8ggp2aj-lix-2.96.0-dev-pre20260523-dev_e5ca862/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/f78lkqnk63pd0kf52zf2wcx35p1nnalr-source`

### Notify maintainers

@Ra77a3l3-jar 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/523527
