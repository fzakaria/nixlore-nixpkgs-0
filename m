From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sddm-astronaut: missing font configuration
Date: Sun, 07 Jun 2026 21:41:37 +0000
Message-ID: <529268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529268
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The package has the fonts at `share/sddm/themes/sddm-astronaut-theme/Fonts/`, so they don't work.
To get them to work I had to:
```nix
let
  astronautSddmThemePkg =
    (pkgs.sddm-astronaut.overrideAttrs (oldAttrs: {
      postInstall = (oldAttrs.postInstall or "") + /* bash */ ''
        mkdir -p $out/share/fonts
        cp -r $out/share/sddm/themes/sddm-astronaut-theme/Fonts/* $out/share/fonts/
      '';
    }));
```
And later:
```nix
  fonts.packages = lib.optional useKDE astronautSddmThemePkg;
```
The second part cannot be accomplished in a package definition, but the package should symlink to `$out/share/fonts/`.

### Steps to reproduce

Try an sddm astronaut theme that has a font config, such as:
```nix
let
  astronautSddmThemePkg =
    (pkgs.sddm-astronaut.overrideAttrs (oldAttrs: {
      postInstall = (oldAttrs.postInstall or "") + /* bash */ ''
        mkdir -p $out/share/fonts
        cp -r $out/share/sddm/themes/sddm-astronaut-theme/Fonts/* $out/share/fonts/
      '';
    })).override
      {
        embeddedTheme = "post-apocalyptic_hacker";
      };
in
{
  fonts.packages = [ astronautSddmThemePkg ];

  services = {
    displayManager = {
      sddm = {
        enable = true;
        theme = "${astronautSddmThemePkg}/share/sddm/themes/sddm-astronaut-theme";
        wayland.enable = true;
        extraPackages = ([ astronautSddmThemePkg ]);
      };
    };
    desktopManager.plasma6.enable = true;
  };
}
```
Notice that the font does not match the example at: https://github.com/Keyitdev/screenshots/blob/master/sddm-astronaut-theme/master/all_themes.gif?raw=true

### Expected behaviour

Fonts show up as expected.

### Screenshots

Without adding fonts:

https://github.com/user-attachments/assets/aa8088e2-335f-448c-a429-c330a7cd54ac

Adding fonts:

https://github.com/user-attachments/assets/0d1e2bf8-c7d3-4d6a-8ede-be4e21d6d4cf

### Relevant log output
```console
N/A
```
### Additional context

N/A

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source`

### Notify maintainers

@danid3v
@uxodb
@qweered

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
GitHub: https://github.com/NixOS/nixpkgs/issues/529268
