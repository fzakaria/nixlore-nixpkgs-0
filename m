From: "Denperidge" <Denperidge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: crash on startup, missing 32-bit libraries & steam now requires user namespaces
Date: Thu, 28 May 2026 17:16:24 +0000
Message-ID: <525154.c4566528637@nixpkgs.nixlore.dev>
In-Reply-To: <525154@nixpkgs.nixlore.dev>
References: <525154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525154#issuecomment-4566528637
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you post your entire config?

With some stuff like browser preferences removed to have even a semblance of brevity, see below!

The dms-greeter is clumsily a hard copy of the service file in unstable until 26.05
```nixos
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, lib, ... }:

let
   unstable = import (builtins.fetchTarball
    "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz"
  ) {
    config.allowUnfree = true;
  };
  home-manager = builtins.fetchTarball "https://github.com/nix-community/home-manager/archive/release-25.11.tar.gz";
  denp = import (builtins.fetchTarball {
    url = "https://github.com/Denperidge-Contrib/nixpkgs/archive/pkg/nemo-compare.tar.gz";
  }) {};
  denp2 = import (builtins.fetchTarball {
    url = "https://github.com/Denperidge-Contrib/nixpkgs/archive/pkg/stasis-1.2.0.tar.gz";
  }) {};

  home-manager = builtins.fetchTarball https://github.com/nix-community/home-manager/archive/release-25.11.tar.gz;
in
{
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  imports =
    [ # Include the results of the hardware scan.
      ./dms-greeter.nix
      ./hardware-configuration.nix
      (import "${home-manager}/nixos")
    ];

  # ----- Technical ---
  # Kernel stuff
  # Bootloader. defaults
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.loader.grub.configurationLimit = 8;

  # Enable ntfs
  boot.supportedFilesystems = [ "ntfs" ];
  boot.binfmt.emulatedSystems = [ "aarch64-linux" ];

  # Update kernel
  boot.kernelPackages = pkgs.linuxPackages_latest;

  swapDevices = [{
    device = "/var/lib/swapfile";
    size = 8 * 1024;
  }];
  zramSwap = {
    enable = true;
    memoryMax = 16 * 1024 * 1024 * 1024;  # 32 gb
  };

   # Nvidia driver config
  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;
  hardware.graphics.extraPackages = with pkgs; [
    rocmPackages.clr
  ];
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false;  # Experimental
    open = false;  # Recommended
    nvidiaSettings = true;
    forceFullCompositionPipeline = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  hardware.bluetooth = {
    enable = true;
    settings = {
      General = {
        ControllerMode = "daul";
        JustWorksRepairing = "confirm";
        Privacy = "device";
      };
    };
  };

  # ----- Inputs & Outputs -----

  # Networking
  networking = {
    hostName = "Desktop";
    # Enable networking
    networkmanager.enable = true;
    interfaces.eth0.wakeOnLan.enable = true;
    nftables.enable = true;
  };

  # Audio
  security.rtkit.enable = true;
  services.pulseaudio.enable = false;
  services.pipewire = {
   enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  console = {
    earlySetup = true;    
    font = "LatGrkCyr-12x22";
  };
 
  home-manager = {
    backupFileExtension = ".old";
    users.cat.home.stateVersion = "23.11";
  };

  # Disable xf86sleep
  systemd.sleep.extraConfig = ''AllowSuspend=no'';

  users.groups.usershare = {};

  # GPG
  programs.gnupg.agent = {
    enable = true;
    pinentryPackage = pkgs.pinentry-qt;
  };

  
  # ----- SERVICES -----
  virtualisation.docker.enable = true;

  # SSH
  services.openssh = {
    enable = true;
    openFirewall = true;
  };

  services.syncthing = {
    enable = true;
    # ...
  };

  # NZXT & Corsair
  systemd.services.nzxthue = {
    script= "${pkgs.hue-plus}/bin/hue candlelight ff3700";
    wantedBy = [ "multi-user.target" ];
  };
  environment.shellAliases.lighton = "sudo hue candlelight ff3700";
  environment.shellAliases.lightoff = "sudo hue fixed 000000";

  programs.direnv.enable = true;  # lauti
  programs.alvr.enable = true;  # VR


  # ----- Nix settings -----
  nix.settings.experimental-features = [ "nix-command" ];
  
  # ----- Technical settings for applications -----
  
  # Add to kernel: Virtual cam
  boot.extraModulePackages = with config.boot.kernelPackages; [
    v4l2loopback
  ];
  boot.extraModprobeConfig = ''
    options v4l2loopback devices=1 video_nr=1 card_label="OBS Cam" exclusive_caps=1
  '';

    # Disable Dualsense touchpad
  services.udev.extraRules = ''
    ATTRS{name}=="Wireless Controller Touchpad", ENV{LIBINPUT_IGNORE_DEVICE}="1"
  '';

  # Lutris
  security.pam.loginLimits = [{
    domain = "cat";
    type = "hard";
    item = "nofile";
    value = "524288";
  }];
  
  # Debugging & auth
  systemd.coredump.enable = true;

  security.polkit.enable = true;
  security.soteria.enable = true;  # Password popups

  # ----- Environment -----
  services.printing.enable = true;
  services.gvfs.enable = true;  # Nemo Network & Devices support
  hardware.xpadneo.enable = true;  # Xbox controller driver
  
  # Internal VPN
  services.zerotierone = {
    enable = true;
    joinNetworks = [ 
      # ...
    ];
  };

  environment = {
    localBinInPath = true;

    sessionVariables = {
      NIXOS_OZONE_WL = "1";  # Vscodium
      GTK_THEME = "Mint-Y-Dark-Pink";
    };

    etc = {
      "xdg/gtk-2.0/gtkrc".text = "gtk-application-prefer-dark-theme=true";
      "xdg/gtk-3.0/settings.ini".text = ''
        [Settings]
        gtk-application-prefer-dark-theme=true
      '';
      "xdg/gtk-4.0/settings.ini".text = ''
        [Settings]
        gtk-application-prefer-dark-theme=true
      '';
    };

    shellAliases = {
      # ...
    };

    # List packages installed in system profile
    systemPackages = with pkgs; [
      # System
      unstable.hyprlock  # Lockscreen
      denp2.stasis  # Idle manager
      mint-themes  # GTK themes
      hue-plus  # LED controller
      xwayland-satellite  # Niri x11 support
      wl-clipboard  # wl-copy & wl-paste

      # Settings
      pavucontrol  # Audio GUI
      wdisplays  # Display GUI

      # User interface
      swaynotificationcenter  # Notifications
      playerctl  # Media buttons
      unstable.way-edges  # Edge GUI

      # Applications
      alacritty  # Terminal Emulator
      photoqt  # Photo viewer
      gthumb  # Basic image editor
      file-roller  # Archive extract GUI, Nemo
      xfce.mousepad  # Text editor
      vlc  # Video player
      # File browser
      (unstable.nemo-with-extensions.override {
        useDefaultExtensions = false;
        extensions = with unstable; [
          nemo-fileroller
          nemo-preview
          nemo-python
          denp.nemo-compare
         ];
      })
      # Nemo actions:
      zenity
      gettext
      meld  # nemo-compare

      cabextract # Steam Protonfixes
    ];
  };

  # ----- Appearance/ricing ---
  # DisplayManager/Windowing
  services.displayManager = {
    dms-greeter = {
      enable = true;
      package = unstable.dms-shell;
      compositor.name = "niri";
      configHome = "/home/cat";
    };
  };
  programs.niri.enable = true;  # Window manager
  # see https://yalter.github.io/niri/Nvidia.html#high-vram-usage-fix
  environment.etc."nvidia/nvidia-application-profiles-rc.d/50-limit-free-buffer-pool-in-wayland-compositors.json".text = ''
    {
      "rules": [
          {
              "pattern": {
                  "feature": "procname",
                  "matches": "niri"
              },
              "profile": "Limit Free Buffer Pool On Wayland Compositors"
          }
      ],
      "profiles": [
          {
              "name": "Limit Free Buffer Pool On Wayland Compositors",
              "settings": [
                  {
                      "key": "GLVidHeapReuseRatio",
                      "value": 0
                  }
              ]
          }
      ]
    }'';
  
  xdg.portal.extraPortals = with pkgs; [
    xdg-desktop-portal-gtk
    xdg-desktop-portal-gnome
    gnome-keyring
  ];
  
  # Default applications
  xdg.mime.defaultApplications = {
    "inode/directory" = [ "nemo.desktop" ];
    "application/x-gnome-saved-search" = [ "nemo.desktop" ];

    "text/plain" = [ "org.xfce.mousepad.desktop" ];
    "application/x-zerosize" = [ "org.xfce.mousepad.desktop" ];
    "application/rtf" = [ "org.xfce.mousepad.desktop" ];
    "text/richtext" = [ "org.xfce.mousepad.desktop" ];
    "text/x-java-source" = [ "org.xfce.mousepad.desktop" ];
    "text/x-python" = [ "org.xfce.mousepad.desktop" ];

    "text/html" = [ "codium.desktop" ];
    "text/markdown" = [ "codium.desktop" ];
    "text/csv" = [ "codium.desktop" ];
    "text/css" = [ "codium.desktop" ];
    "text/javascript" = [ "codium.desktop" ];
    "application/json" = [ "codium.desktop" ];
    "application/rss+xml" = [ "codium.desktop" ];
    "application/x-shellscript" = [ "codium.desktop" ];
    "application/x-sh" = [ "codium.desktop" ];

    "image/webp" = [ "org.photoqt.PhotoQt.desktop" ];
    "image/svg+xml" = [ "org.photoqt.PhotoQt.desktop" ];
    "image/tiff" = [ "org.photoqt.PhotoQt.desktop" ];
    "image/vnd.adobe.photoshop" = [ "org.photoqt.PhotoQt.desktop" ];
    "image/png" = [ "org.photoqt.PhotoQt.desktop" ];
    "image/openraster" = [ "org.photoqt.PhotoQt.desktop" ];
    "image/jxl" = [ "org.photoqt.PhotoQt.desktop" ];
    "image/jpeg" = [ "org.photoqt.PhotoQt.desktop" ];
    "image/x-icns" = [ "org.photoqt.PhotoQt.desktop" ];
    "image/vnd.microsoft.icon" = [ "org.photoqt.PhotoQt.desktop" ];
    "image/heif" = [ "org.photoqt.PhotoQt.desktop" ];
    "image/gif" = [ "org.photoqt.PhotoQt.desktop" ];
    "image/x-win-bitmap" = [ "org.photoqt.PhotoQt.desktop" ];
    "image/x-canon-crw" = [ "org.photoqt.PhotoQt.desktop" ];
    "image/bmp" = [ "org.photoqt.PhotoQt.desktop" ];
    "image/avif" = [ "org.photoqt.PhotoQt.desktop" ];
    "image/x-portable-bitmap" = [ "org.photoqt.PhotoQt.desktop" ];
  };

  programs.dconf.profiles.user.databases = [
    {
      # use dconf-editor to find existing
      settings = {
        "org/gnome/desktop" = {
          GDesktopColorScheme = "prefer-dark";
        };
        "org/gnome/desktop/interface" = {
          accent-color = "pink";
          color-scheme = "prefer-dark";
          gtk-theme = "Mint-Y-Dark-Pink";
        };
        "org/gnome/desktop/default-applications/terminal" = {
          exec = "alacritty";
        };
        "org/cinnamon/desktop/interface" = {
          can-change-accels = true;
        };
        "org/cinnamon/desktop/applications/terminal" = {
          exec = "alacritty";
        };
        "org/nemo/preferences" = {
          # ...
        };
        "org/nemo/preferences/menu-config" = {
          # ...
        };
      };
    }
  ];

  # ----- Users -----
  services.xserver.xkb = {
    layout = "be";
    variant = "nodeadkeys";
  };

  time.timeZone = "Europe/Brussels";
  i18n.defaultLocale = "en_GB.UTF-8";
  console.keyMap = "be-latin1";  # Configure console keymap
  
  users.groups.cat = {};
  
  users.users.cat = {
    isNormalUser = true;
    description = "Cat";
    extraGroups = [ "cat" "networkmanager" "wheel" "audio" "gamemode" "seat" "usershare" ];
    packages = with pkgs; [
      # Dev
      hyfetch  # Terminal welcome
      libnotify  # notify-send
      git
      gh

      python314
      
      nixfmt-rfc-style
      # > LSP's <
      shellcheck 
      bash-language-server
      pyright
      typescript-language-server
      nil
      vscode-json-languageserver
      lua-language-server

      # Applications
      spotify  # Music
      onlyoffice-desktopeditors  # Office suite

      # Creative
      davinci-resolve
      pinta
      godot_4

      # Recorder
      (wrapOBS {
        plugins = with obs-studio-plugins; [
          droidcam-obs
        ];
      })

      # Tools
      (wineWowPackages.full.override {
        wineRelease = "staging";
        mingwSupport = true;
      })
      winetricks
      yt-dlp
      metadata-cleaner
      wayback
      
      # Videos game
      adwaita-icon-theme  # Lutris
      heroic  # GOG & Epic Games Launcher

      # Videos game
      (lutris.override {
        extraLibraries = pkgs: [
          libthai
        ];
      })
    ] ++ (with unstable; [
      stremio-linux-shell
      # Dev
      #pipx  # Isolated python runner
      pragtical  # IDE
      pylyzer  # Python LSP
      nixd  # Nix LSP
      # > IDE <
      (vscode-with-extensions.override {
        vscode = vscodium;
        vscodeExtensions = with vscode-extensions; [
          jnoortheen.nix-ide
          #pylyzer.pylyzer  
          #ms-python.python
          ms-python.vscode-pylance
          rust-lang.rust-analyzer
          catppuccin.catppuccin-vsc
          catppuccin.catppuccin-vsc-icons
        ] ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
          {
            name = "twig-language-2";
            publisher = "mblode"; 
            version = "0.9.4";
            sha256 = "sha256-JbcygVMAsjF+jWZ7AlxkR+Q7skX1VYvgc0veSA1vsiU=";
          }
        ];
      })

      # Applications
      floorp-bin  # Web browser
      anytype  # Note taking

      # Social
      beeper
      discord
      jami

      ffmpeg-full
      p7zip
      unar
      dysk
      fd
      htop
    ]);
  };

  fonts.packages = with pkgs; [
    montserrat
    league-gothic
    league-spartan
    monaspace
  ];

  home-manager.users.cat = {
    # Default applications (home-manager)
    xdg.mimeApps = {
      enable = true;
      defaultApplications = {
        "text/html" = [ "librewolf.desktop" ];
        "x-scheme-handler/http" = [ "librewolf.desktop" ];
        "x-scheme-handler/https" = [ "librewolf.desktop" ];
        "x-scheme-handler/about" = [ "librewolf.desktop" ];
        "x-scheme-handler/unknown" = [ "librewolf.desktop" ];
      };
    };
    services.hyprpaper = {  # Wallpaper
      enable = true;
      # ...
    };
    xdg.desktopEntries.librewolf = {
      name = "Librewolf";
      exec = "${pkgs.librewolf}/bin/librewolf";
    };
    programs.librewolf = {
      enable = true;
      # ...      
    };
    # Notification daemon
    services.swaync = {
      enable = true;
    };
    # Application launcher
    programs.vicinae = {
      enable = true;
      systemd.enable = true;
    };
    systemd.user.services = {
      # Waybar but in the edges
      way-edges = {
        # ...
      };
      stasis = {
        # ...
      };
    };
  };

  # ----- Applications -----
  programs.bash = {
    enable = true;
  };

  programs.firefox = {
    enable = true;
    preferencesStatus = "user";
  };

  # Videos game
  programs.gamemode.enable = true;

  programs.steam = {
    enable = true;
    protontricks.enable = true;
    #remotePlay.openFirewall = true;
    extraCompatPackages = [ unstable.proton-ge-bin ];
    extest.enable = true;  # wayland
  };

  system.stateVersion = "23.11"; # Did you read the comment?
}
```
