From: "WaytrueDeng" <WaytrueDeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rPackages.pdftools: failed to build due to package poppler-data was not found in the pkg-config search path.
Date: Mon, 25 Aug 2025 05:14:44 +0000
Message-ID: <436677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436677
X-GitHub-Login: WaytrueDeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

❯ sudo nix run nix-darwin/master#darwin-rebuild -- switch --flake ~/Documents/nix-config
building the system configuration...
trace: warning: waytrue profile: You have set either `nixpkgs.config` or `nixpkgs.overlays` while using `home-manager.useGlobalPkgs`.
This will soon not be possible. Please remove all `nixpkgs` options when using `home-manager.useGlobalPkgs`.

error: builder for '/nix/store/fdrmy2x1myiqy9z51vvjkbmn2nwdjrac-r-pdftools-3.5.0.drv' failed with exit code 1;
       last 24 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/gznya8kavqr3dh9j8q3ly9w1jrk7fhis-pdftools_3.5.0.tar.gz
       > source root is pdftools
       > setting SOURCE_DATE_EPOCH to timestamp 1741014605 of file "pdftools/MD5"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Running phase: checkPhase
       > Running phase: glibPreInstallPhase
       > Running phase: installPhase
       > * installing *source* package ‘pdftools’ ...
       > ** this is package ‘pdftools’ version ‘3.5.0’
       > ** 成功将‘pdftools’程序包解包并MD5和检查
       > ** using staged installation
       > Found pkg-config cflags and libs!
       > Using PKG_CFLAGS=-I/nix/store/d6qhj354xqc83j31gm3s016hl6dnk24c-poppler-glib-25.07.0-dev/include/poppler/cpp
       > Using PKG_LIBS=-L/nix/store/4l92nz3a1rsnsjs4by7qn21fx1hkxbga-poppler-glib-25.07.0/lib -lpoppler-cpp
       > Package poppler-data was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `poppler-data.pc'
       > to the PKG_CONFIG_PATH environment variable
       > No package 'poppler-data' found
       > ERROR: configuration failed for package ‘pdftools’
       > * removing ‘/nix/store/jkjzsc34dzj6wrc3813fngw7fxipg37k-r-pdftools-3.5.0/library/pdftools’
       For full logs, run:
         nix log /nix/store/fdrmy2x1myiqy9z51vvjkbmn2nwdjrac-r-pdftools-3.5.0.drv
error: 1 dependencies of derivation '/nix/store/6rvvzmh90rv0j0qg5dxqaqpsa3aigx1b-R-4.5.1-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rc7cyqgd5zc93mlxrng8hjnxqpzpyvxz-R-4.5.1-wrapper-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q0krv3pmfi2gj2myjl0mkh384c45wxmf-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q16s9p5kmz07sg5fk0h8rflx47q9y907-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/znj9ia318r156m8p41kgchvlxildqdrf-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/aps4vg33jvgcgigxnp0z2giy7rq6cyr0-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g1v7qnrrvqi1a8xgqinl31mdxw04krqx-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m7szr8lprgq7h5fcpdbafjjsdl017vgc-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rnyy6armdrg5xrxzr1yg05abi04wk61k-activation-waytrue.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0wadv0gml7ihf5d19q8frp1midp48plb-darwin-system-25.11.8df64f8.drv' failed to build

### Steps to reproduce

{ config
, pkgs
, lib
, ...
}:
let
  isDarwin = pkgs.stdenv.hostPlatform.isDarwin;
  isLinux = pkgs.stdenv.hostPlatform.isLinux;
  tex = (pkgs.texlive.combine {
    inherit (pkgs.texlive) scheme-full
      dvisvgm dvipng# for preview and export as html
      wrapfig amsmath ulem hyperref capt-of;
    #(setq org-latex-compiler "lualatex")
    #(setq org-preview-latex-default-process 'dvisvgm)
  });
  tidyplots = pkgs.rPackages.buildRPackage {
    name = "tidyplots";
    src = pkgs.fetchFromGitHub {
      owner = "jbengler";
      repo = "tidyplots";
      rev = "0a89bcbf3687f4884cdac2e651717431f1fb5cb8"; # 替换为实际commit ID
      sha256 = "16c76k6523pp5jx3plrzfh63hpgabdfik5apv9pc839l0nbw1qwy"; # 通过nix-prefetch-url获取
    };
    propagatedBuildInputs = with pkgs.rPackages; [
      ggplot2
      dplyr
      tidyr
      purrr
      tibble
      stringr
      scales
      gridExtra # 常见缺失依赖
      forcats
      ggbeeswarm
      ggpubr
      ggrastr
      ggrepel
      Hmisc
      htmltools
      patchwork
      rix
    ];
  };
in
{
  home.username = "waytrue";
  home.homeDirectory = lib.mkForce (
    if isDarwin
    then "/Users/waytrue"
    else "/home/waytrue"
  );

  home.packages = with pkgs;
    [
      poppler_data
...
      (rWrapper.override
        {
          packages = [
            rPackages.org_Hs_eg_db
            rPackages.haven
            rPackages.clusterProfiler
            rPackages.decoupleR
            rPackages.pheatmap
            rPackages.svglite
            tidyplots
            rPackages.multipanelfigure
            rPackages.vroom
            rPackages.sf
            rPackages.openxlsx
            rPackages.lattice
            rPackages.magrittr
            rPackages.tidyverse
            rPackages.ggplot2
            rPackages.httpgd
            rPackages.languageserver
          ];
        })
    ]
    ++ (
      if isDarwin
      then [
        darwin.trash
        raycast
        imagej
      ]
      else [
        # 确保以下包名有效：
...
      ]
    );

  nixpkgs.overlays = [
    (self: super: {
      rPackages = super.rPackages.override {
        overrides = rself: rsuper: {
          tidyplots = rself.buildRPackage {
            name = "tidyplots";
            src = super.fetchFromGitHub {
              owner = "jbengler";
              repo = "tidyplots";
              rev = "COMMIT_HASH"; # 替换为实际commit ID
              sha256 = "HASH_VALUE"; # 通过nix-prefetch-url获取
            };
            propagatedBuildInputs = with rself; [
              ggplot2
              tidyverse
              # 添加其他DESCRIPTION中的依赖
            ];
          };
        };
      };
    })
  ];
  programs.home-manager.enable = true;

  programs.aerospace = lib.mkIf isDarwin {
    enable = true;
    userSettings = lib.trivial.importTOML ./config/aerospace/aerospace.toml;
  };
  programs.nushell = {
    enable = true;
    shellAliases = {
      ns = "doas nixos-rebuild switch --flake ${config.home.homeDirectory}/Documents/nix-config#waytrue-desktop";
      hmf = "nvim ${config.home.homeDirectory}/Documents/nix-config/home/home.nix";
    };
  };

  programs.fish = {
    enable = true;
    functions = {
      y = ''
        set tmp (mktemp -t "yazi-cwd.XXXXXX")
        yazi $argv --cwd-file="$tmp"
        if read -z cwd < "$tmp"; and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
          builtin cd -- "$cwd"
        end
        rm -f -- "$tmp"
      '';
    };
    shellInit = ''
      set -gx EDITOR nvim  # 全局生效
    '';
  };
  programs.starship = {
    enable = true;
    enableNushellIntegration = true;
    enableFishIntegration = true;
  };

  programs.zoxide = {
    enable = true;
    enableNushellIntegration = true;
    enableFishIntegration = true;
  };

  home.file = {
    ".config/waybar".source = ./config/waybar;
    ".config/rofi".source = ./config/rofi;
    ".config/nvim".source = ./config/nvim;
  };

  #imports = [./nvf.nix];
  imports = [ ./tmux.nix ];
  home.stateVersion = "25.05";
  home.sessionVariables.XMODIFIERS = "@im=fcitx";

  # Linux 专属配置
  xdg.mimeApps = lib.mkIf isLinux {
    enable = true;
    defaultApplications = {
      "application/xhtml+xml" = "microsoft-edge.desktop";
      "text/html" = "microsoft-edge.desktop";
      "text/xml" = "microsoft-edge.desktop";
      "x-scheme-handler/ftp" = "microsoft-edge.desktop";
      "x-scheme-handler/http" = "microsoft-edge.desktop";
      "x-scheme-handler/https" = "microsoft-edge.desktop";
    };
  };

  wayland.windowManager.hyprland = lib.mkIf isLinux {
    enable = true;
    systemd.enable = true;
    systemd.enableXdgAutostart = true;
    extraConfig = lib.fileContents ./config/hyprland.conf;
  };

  programs.waybar = lib.mkIf isLinux { enable = true; };
  programs.wlogout = lib.mkIf isLinux { enable = true; };
  programs.rofi = lib.mkIf isLinux {
    enable = true;
    package = pkgs.rofi-wayland;
  };

  fonts.fontconfig = lib.mkIf isLinux {
    enable = true;
    defaultFonts = {
      monospace = [ "LXGW WenKai Mono" "Noto Sans Mono CJK SC" "Sarasa Mono SC" "DejaVu Sans Mono" ];
      sansSerif = [ "LXGW WenKai" ];
      serif = [ "DejaVu Serif" ];
    };
  };

  services.mako = lib.mkIf isLinux {
    enable = true;
    defaultTimeout = "5";
  };

  services.blueman-applet = lib.mkIf isLinux {
    enable = true;
  };
}

### Expected behaviour

successfully build

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/bs1sz392mx4ig6l17a6baj8qv1w9pr4s-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436677
