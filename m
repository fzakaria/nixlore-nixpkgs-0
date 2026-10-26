From: "biskasarchaniotakis" <biskasarchaniotakis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: modrinth-app: stuck compiling and build cache doesnt exist on hydra server
Date: Mon, 26 Oct 2026 09:09:57 +0000
Message-ID: <579149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579149
X-GitHub-Login: biskasarchaniotakis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

i use modrinth-app run home-manager switch and it self-compiles modrinthand stops at a harmless warning and it just stops compiling,also why is there no build cache in hydra for this?

### Steps to reproduce

just add `modrinth-app` to your home.packages and see it gets stuck
~/.config/home-manager/home.nix:
```nix
{ config, unstable, pkgs, lib, ... }:

let
  fxConfig = builtins.fetchurl {
    url = "https://raw.githubusercontent.com/MrOtherGuy/fx-autoconfig/master/program/config.js";
    sha256 = "1mx679fbc4d9x4bnqajqx5a95y1lfasvf90pbqkh9sm3ch945p40";
  };

  floorpFx = pkgs.floorp-bin.override {
    extraPrefsFiles = [ fxConfig ];
  };
in
{
  nixpkgs.config.allowUnfree = true;
  #unstable.config.allowUnfree = true;
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "george";
  home.homeDirectory = "/home/george";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.05"; # Please read the comment before changing.

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = with pkgs; [
    kitty
    kdePackages.breeze
    kdePackages.okular
    unstable.intellij-idea
    unstable.rust-rover
    unstable.clion
    unstable.rustup
    unstable.godot-mono
    unstable.blender
    candy-icons
    #modrinth-app
    bitwarden-desktop
    prismlauncher
    javaPackages.compiler.temurin-bin.jdk-25 
    unstable.zed-editor-fhs
    obs-studio
    neovide
    #fluxer
    element-desktop
    (discord.override {
      withOpenASAR = true;
      withVencord = true;
    })
  ];

  # Overlays
  #home-manager.users.george.pkgs.overlays = [
  #  inputs.fluxurl.overlays.default
  #  inputs.obsidian.overlays.default
  #];

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/george/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    EDITOR = "nvim";
    XCURSOR_THEME = "breeze_cursors";
    XCURSOR_SIZE = "24";
  };
  
  # Cursor
  home.pointerCursor = {
    enable = true;
    name = "breeze_cursors";
    package = pkgs.kdePackages.breeze;
    size = 24;
    
    gtk.enable = true;
    x11.enable = true;
  };

  # Keep GTK applications consistent.
  gtk = {
    enable = true;
    cursorTheme = {
      name = "breeze_cursors";
      package = pkgs.kdePackages.breeze;
      size = 24;
    };
    iconTheme = {
      name = "candy-icons";
      package = pkgs.candy-icons;
    }; 
  }; 
  
  # Programs
  programs.nvchad.enable = true;
  programs.nvchad.extraPackages = with pkgs; [
    ripgrep
    lua-language-server
    stylua
  ];
  programs.obsidian.enable = true;
  programs.kitty = {
    enable = true;
    settings = {
      font_family = "JetBrainsMono Nerd Font";
      font_size = 12;

      background = "#111318";
      foreground = "#e2e5ed";
      selection_background = "#454b60";
      selection_foreground = "#ffffff";

      background_opacity = "0.85";

      confirm_os_window_close = 0;
      enable_audio_bell = false;

      cursor_shape = "block";
      window_padding_width = 8;
    };
    keybindings = {
      "ctrl+shift+enter" = "new_window";
      "ctrl+shift+w" = "close_window";
    };
  };
  programs.starship = {
    enable = true;
    # Configuration written to ~/.config/starship.toml
    settings = {
      # add_newline = false;

      # character = {
      #   success_symbol = "[➜](bold green)";
      #   error_symbol = "[➜](bold red)";
      # };

      # package.disabled = true;
    };
  };
  

  programs.floorp = {
    enable = true;
    package = floorpFx;
  };
  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}```
~/.config/home-manager/flake.nix
look at the flake under

### Minimal reproducer

```nix
{
    description = "Home Manager Config";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
        nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
        fluxer.url = "github:Hy4ri/fluxer-flake";
        home-manager = {
            url = "github:nix-community/home-manager/release-26.05";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        nix4nvchad = {
            url = "github:nix-community/nix4nvchad";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        obsidian-extensions = {
            url = "github:karaolidis/nix-obsidian-extensions";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs = { nixpkgs, nixpkgs-unstable, home-manager, nix4nvchad, ... }: let
        system = "x86_64-linux";
        pkgs = import nixpkgs { inherit system; };
        unstable = import nixpkgs-unstable { inherit system; config.allowUnfree=true; };
    in {
        homeConfigurations."george" = home-manager.lib.homeManagerConfiguration {
            inherit pkgs;

            extraSpecialArgs = {
                #inherit inputs;
                inherit unstable;
            };

            modules = [
                nix4nvchad.homeManagerModules.default
                ./home.nix
            ];
        };
    };
}
```

### Expected behaviour

it to download from cache or at least self compile

### Screenshots

i dont really have screenshots

### Relevant log output

```console
... i said i dont have the logs it took 2h focus on fixing the no cache problem
```

### Additional context

fix the no cache problem

### System metadata

home-manager switch --flake ~/.config/home-manager#george

### Notify maintainers

@getchoo  @Hythera @encode42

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
GitHub: https://github.com/NixOS/nixpkgs/issues/579149
