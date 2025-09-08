From: "snorrwe" <snorrwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: catppuccin-sddm
Date: Mon, 08 Sep 2025 12:22:09 +0000
Message-ID: <441194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441194
X-GitHub-Login: snorrwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I have the following package configuration for `catppuccin-sddm`:

```nix
environment.systemPackages = with pkgs; [
    (pkgs.catppuccin-sddm.override {
      flavor = "mocha";
      background = ./wallpaper.jpg;
      loginBackground = true;
    })
];
```

Where `wallpaper.jpg` is a valid jpeg file.

Looks like the substitution fails on this line: https://github.com/NixOS/nixpkgs/blob/8eb28adfa3dc4de28e792e3bf49fcf9007ca8ac9/pkgs/by-name/ca/catppuccin-sddm/package.nix#L65-L69


### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/2h3dv0fli2dm7r5q223vgs3acjzqzq04-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
rm -rf ./themes ./zips
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
substituteStream() in derivation catppuccin-sddm-1.1.2: ERROR: pattern Background=\"backgrounds/wall.jpg\" doesn't match anything in file '/nix/store/f85hrsxqyxdbhqifr14sqig4rbw1brs5-catppuccin-sddm-1.1.2/share/sddm/themes/catppuccin-mocha-mauve/theme.conf'
```

### Additional context

The `theme.conf` file the error mentions is completely empty

```sh
$ cat /nix/store/f85hrsxqyxdbhqifr14sqig4rbw1brs5-catppuccin-sddm-1.1.2/share/sddm/themes/catppuccin-mocha-mauve/theme.conf

```
Edit: The last nixpkgs revision I've built with, that was successful, was `d7600c775f877cd87b4f5a831c28aa94137377aa`.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.3-zen1, NixOS, 25.11 (Xantusia), 25.11.20250830.d7600c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source`
```

### Notify maintainers

@Gipphe 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/441194
