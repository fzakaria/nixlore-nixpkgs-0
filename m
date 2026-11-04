From: "zedeska-code" <zedeska-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: joplin-desktop: aborts when opening file chooser
Date: Wed, 04 Nov 2026 12:41:21 +0000
Message-ID: <583179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583179
X-GitHub-Login: zedeska-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`joplin-desktop` aborts with a core dump as soon as a native file dialog is opened, e.g. via File → Import or File → Export and selecting any format. The rest of the app (including sync) works normally.



The wrapper generated for `joplin-desktop` only adds `gsettings-desktop-schemas` to `XDG_DATA_DIRS`:

```
XDG_DATA_DIRS='/nix/store/...-gsettings-desktop-schemas-50.1/share/gsettings-schemas/gsettings-desktop-schemas-50.1'$XDG_DATA_DIRS
```

`org.gtk.Settings.FileChooser` is provided by `gtk3`, which is not on that path. Other Electron apps in nixpkgs (e.g. `bitwarden-desktop`) open the file chooser fine on the same system.

### Steps to reproduce

1. Install `joplin-desktop` from nixpkgs-unstable (here via Home Manager).
2. Launch `joplin-desktop` from a terminal.
3. Go to File → Import (or Export).
4. Click any format.
5. The app aborts with the error above.

### Minimal reproducer

```nix
# flake.nix

{
  description = "My NixOS system";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config = {
          allowUnfree = true;
        };
      };
    in
    {

      nixosConfigurations = {
        nixos = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };

          modules = [
            ./nixos/configuration.nix
          ];
        };
      };
      homeConfigurations = {
        "user@nixos" = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          extraSpecialArgs = { inherit inputs; };
        };
      };
    };
}
```

### Expected behaviour

The native file/folder chooser opens.

### Screenshots

_No response_

### Relevant log output

```console
(joplin-desktop:288451): GLib-GIO-ERROR **: 11:51:48.298: Settings schema 'org.gtk.Settings.FileChooser' is not installed
[1]    288451 abort (core dumped)  joplin-desktop
```

### Additional context

- NixOS, flake-based configuration, nixpkgs channel: unstable.
- Desktop environment / WM: `Hyprland`, session type: `Wayland`
- Suspected cause: the Joplin derivation's GApps wrapper does not include `gtk3`'s schemas. This is based on the wrapper contents above; I have not checked the derivation itself.
- Workaround: wrapping the package to add gtk3's schemas to `XDG_DATA_DIRS`:

  ```nix
  pkgs.symlinkJoin {
    name = "joplin-desktop-gtk-schemas";
    paths = [ pkgs.joplin-desktop ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/joplin-desktop \
        --prefix XDG_DATA_DIRS : "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
    '';
  }
  ```

  `confirmed working`



### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.11 (Zokor), 26.11.20261027.f05535a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `""`
 - nixpkgs: `/nix/store/apasl3kig275m2avsl6aqs3nznpbamxq-source`

Package version : 3.7.21

### Notify maintainers

@fugidev 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/583179
