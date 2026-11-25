From: "b0inbot" <b0inbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord: no desktop file installed with flake
Date: Wed, 25 Nov 2026 02:19:23 +0000
Message-ID: <592785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592785
X-GitHub-Login: b0inbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I have discord and another package that includes a .desktop file (i used spotify) installed via a flake and enabling that flake via 'nix profile add'. 

When this happens, the spotify .desktop file is included in nix-profile folder, shows up in my DM (gnome) and works fine. However, no discord .desktop file ever shows up.


### Steps to reproduce


1. create flake
2. remove any other flakes within nix profile.
2. `nix profile add ./`
3. check .nix-profile, only spotify exists

```
$ find /home/boin/.nix-profile/share/applications -iname \*desktop
/home/boin/.nix-profile/share/applications/spotify.desktop
```

### Minimal reproducer

```nix
{
  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-26.05/nixexprs.tar.zst";
  };

  outputs = inputs: {
    packages = builtins.mapAttrs (
      system: _:
      let
        pkgs = import inputs.nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
      in
      {
        default = pkgs.symlinkJoin {
          name = "all";
          paths = with pkgs; [
	    spotify
            discord
          ];
      }
    ) inputs.nixpkgs.legacyPackages;
  };
}
```

### Expected behaviour

We would expect to see two .desktop files:

```
$ find /home/boin/.nix-profile/share/applications -iname \*desktop
/home/boin/.nix-profile/share/applications/spotify.desktop
/home/boin/.nix-profile/share/applications/discord.desktop
```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

My hunch is that in the discord package, the "applications" folder is a symlink, and in others it's a folder. So when they get merged into .nix-profile/ only one takes precedence. 

This symlink is created here: https://github.com/NixOS/nixpkgs/blob/2786a2a72088ecf32aea5b3ec52099e6a7cff78f/pkgs/by-name/di/discord/linux.nix#L258 on nixos-unstable. 

I was able to work around this via:

```nix
(discord.overrideAttrs (oldAttrs: {
  postInstall = (oldAttrs.postInstall or "") + ''
    rm "$out/share/applications" 
    mkdir -p "$out/share/applications"
    ln -s "$desktopItem/share/applications/discord.desktop" $out/share/applications/
  '';
}))
```

Once i do that in my flake, it shows both.


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.4, NixOS, 26.05 (Yarara), 26.05.14234.f1e5c356f35d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/xqp0sr52bkldfw5fd35r3x1b4pxq8vhg-nixos-26.05/nixos`

### Notify maintainers

@Artturin 
@_4evy
@Infinidoge 
@jopejoe1
@Scrumplex
@sophiebsw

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
GitHub: https://github.com/NixOS/nixpkgs/issues/592785
