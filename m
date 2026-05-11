From: "StrawbDevEmma" <StrawbDevEmma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: niri: black screen/no output when started from display manager
Date: Mon, 11 May 2026 00:04:32 +0000
Message-ID: <518280.c4416692184@nixpkgs.nixlore.dev>
In-Reply-To: <518280@nixpkgs.nixlore.dev>
References: <518280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518280#issuecomment-4416692184
X-GitHub-Login: StrawbDevEmma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

heres my config
```# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, pkgs-stable, pkgs-rpcs3, options, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

#  nix.nixPath = 
#  	options.nix.nixPath.default ++
#	[ "nixpkgs-overlays=/etc/nixos/overlays" ]
#  ;
  
#  nixpkgs.overlays = [inputs.millennium.overlays.default];

  nix.settings.experimental-features = [ "nix-command" "flakes"];

  zramSwap.enable = true;
  
  hardware.bluetooth.enable = true;

  hardware.graphics.enable32Bit = true;
  # Bootloader.
  boot.loader.grub.enable = false;
  #boot.loader.grub.device = "/dev/nvme0n1p1";
  #boot.loader.grub.useOSProber = true;
  boot.loader.systemd-boot.enable = true;

  # Use zen kernel.
  boot.kernelPackages = pkgs.linuxPackages_zen;


  boot.kernelPatches = [ {
  	name = "amdgpu-p2pdma-config";
  	patch = null;
  	extraConfig = ''
  		PCI_P2PDMA y
  		DMABUF_MOVE_NOTIFY y
  		HSA_AMD_P2P y
  		'';
  	} ];
  # Make some extra kernel modules available to NixOS
  boot.extraModulePackages = with config.boot.kernelPackages;
    [ v4l2loopback.out ];

  # Activate kernel modules (choose from built-ins and extra ones)
  boot.kernelModules = [
  	# Gpu drivers
  	"amdgpu"
    # Virtual Camera
    "v4l2loopback"
    #iscsi
    "iscsi_tcp"
  ]; 

  # Set initial kernel module settings
  boot.extraModprobeConfig = ''
  	# amdgpu settings for stability
    options amdgpu gpu_recovery=1 ppfeaturemask=0xffff7fff runpm=0
    # v4l2 setup
    # exclusive_caps: Skype, Zoom, Teams etc. will only show device when actually streaming
    # card_label: Name of virtual camera, how it'll show up in Skype, Zoom, Teams
    # https://github.com/umlaeute/v4l2loopback
    options v4l2loopback devices=2 video_nr=10 card_label="OBS Cam" exclusive_caps=1
    options kvm_amd nested=1
  '';

  


#   boot.binfmt.registrations = {
#   	#"mipsel-linux:M::\x7fELF\x01\x01\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x02\x00\x08\x00\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00:\xff\xff\xff\xff\xff\xff\xff\x00\x00\xff\xff\xff\xff\xff\xff\xff\xfe\xff\xff\xff\xff\xff\xff\xff\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x20\x00\x00\x00:/run/binfmt/mipsel-linux"
#     mipsel-linux = {
#       magicOrExtension = ''\x7fELF\x01\x01\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x02\x00\x08\x00\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00'';
#       mask = ''\xff\xff\xff\xff\xff\xff\xff\x00\x00\xff\xff\xff\xff\xff\xff\xff\xfe\xff\xff\xff\xff\xff\xff\xff\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x20\x00\x00\x00'';
#     };
#   };
# 
#   boot.binfmt.registrations.mipsel-linux.interpreter = /home/emily/PS2Linux/qemu/build/mipsel-linux-user/qemu-mipsel-static;
# 
#   
#   boot.binfmt.preferStaticEmulators = true;
# 


 # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
   
  
 # Enable appimages
  programs.appimage.enable = true;
  programs.appimage.binfmt = true;

  programs.nix-ld.enable = true;

  programs.nix-ld.libraries = with pkgs; [

    # Add any missing dynamic libraries for unpackaged programs

    # here, NOT in environment.systemPackages
    pkg-config	
	bash
	python313Packages.libusb1
	python312Packages.intelhex
	python313Packages.intelhex
	nix-search-cli
  ];
  

  
  networking.hostName = "polaris-nix"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.


  networking.hosts =
  {
  	"127.0.0.1" = ["localhost"];
  	"10.10.0.17" = ["truenas.server.lan"];
  };
  # Enable networking
  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.powersave = false;
  
  # services.create_ap = {
  #   enable = true;
  #   settings = {
  #     INTERNET_IFACE = "enp30s0";
  #     WIFI_IFACE = "wlp35s0f3u3u1";
  #     SSID = "polaris-nix";
  #     PASSPHRASE = "";
  #     COUNTRY="US";
  #     FREQ_BAND=5;
  #     #CHANNEL=116;
  #     IEEE80211N=1;
  #     IEEE80211AC=1;
  #     #IEEE80211AX=0;
  #   };
  # };

  fileSystems."/net/truenas.server.lan" = {
	device = "truenas.server.lan:/mnt/Pool1/Homes/";
	fsType = "nfs";
	options = [ "_netdev" "nofail" ]; # Essential prevents boot hang
   };

  fileSystems."/mnt/gameISCSI" = {
  	device = "/dev/disk/by-uuid/f92fec34-d259-479a-bf4b-cc6cad2fe3c4";
  	fsType = "btrfs";
  	options = [ "_netdev" "nofail" ]; # Essential prevents boot hang and waits for network to be up
  };

  networking.firewall.checkReversePath = false;

  #networking.wg-quick.interfaces.wg0.configFile = "/etc/nixos/files/wireguard/wg0.conf";
   
  # optional, but ensures rpc-statsd is running for on demand mounting
  boot.supportedFilesystems = [ "nfs" "ntfs"];


  #iscsi
  services.openiscsi = {
  	enable = true;
	name = "iqn.2026-01.com.nixos:polaris-nix";
	
  	discoverPortal = "10.10.0.17:3260";
  };

 # Custom systemd service for logging in to a specific iSCSI target, you can name the service whatever youd like
  systemd.services.iscsi-login-steam-library = {
    description = "Login to iSCSI target iqn.2005-10.org.freenas.ctl:steam-library";
    after = [ "network.target" "iscsid.service" ];
    wants = [ "iscsid.service" ];
    serviceConfig = {
      ExecStartPre = "${pkgs.openiscsi}/bin/iscsiadm -m discovery -t sendtargets -p 10.10.0.17";
      ExecStart = "${pkgs.openiscsi}/bin/iscsiadm -m node -T iqn.2005-10.org.freenas.ctl:steam-library -p 10.10.0.17 --login";
      ExecStop = "${pkgs.openiscsi}/bin/iscsiadm -m node -T iqn.2005-10.org.freenas.ctl:steam-library -p 10.10.0.17 --logout";
      Restart = "on-failure";
      RemainAfterExit = true;
    };
    wantedBy = [ "multi-user.target" ];
  };

  #Fuse filesystem that returns symlinks to executables based on the PATH of the requesting process. 
  #This is useful to execute shebangs on NixOS that assume hard coded locations in locations like /bin or /usr/bin etc.
  services.envfs.enable = true;
  services.gvfs.enable = true;

  # Set your time zone.
  time.timeZone = "America/New_York";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };


  users.groups.nfs = {
  	gid = 1003;
  };
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.emily = {
    isNormalUser = true;
    description = "Emily";
    extraGroups = [ "networkmanager" "wheel" "dialout" "nfs"];
    packages = with pkgs; [];
  };
  users.users.ftp = {
    isNormalUser = true;
    description = "FTP";
    extraGroups = [ "networkmanager" ];
    packages = with pkgs; [];
  };
  programs.fish.enable = true;
  users.defaultUserShell = pkgs.fish;
# 
#   environment.shellAliases = {
#   };


  security.polkit.enable = true;
  security.sudo.enable = true;
  security.doas.enable = true;
  security.doas.extraRules = [{
  # Same as default, just with persistence
  groups = [ "wheel" ];
  	noPass = !config.security.doas.wheelNeedsPassword;
 	persist = config.security.doas.wheelNeedsPassword;
  }];



  # GUI shtufff
  xdg.portal.enable = true;
  xdg.portal.config =
  {
    common = {
      default = [
        "gtk"
        "gnome"
      ];
    };
  };
  services.displayManager.sddm.wayland.enable = true;
  programs.xwayland.enable = true;
  services.displayManager.sddm.enable = true;
  programs.niri.enable = true;
  #programs.niri.package = pkgs-stable.niri;

  services.desktopManager.plasma6.enable = true;

  programs.partition-manager.enable = true;
  programs.kdeconnect.enable = true;

  programs.direnv.enable = true;

  # Steam stuff
  programs.steam = {
    enable = true;
 #   package = pkgs.steam-millennium;
    protontricks.enable = true;
    protontricks.package = pkgs-stable.protontricks;
  
  };

  #programs.wireshark.enable = true;

  programs.firefox.enable = true;

  #services.udev.packages = [pkgs.openhantek6022];
  

  #virtualization

  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;
  virtualisation.libvirtd.qemu.vhostUserPackages = [ pkgs.virtiofsd ];




 #systemd and PAM configuration to set NOFILE and MEMLOCK limits to 32768, 
 #This change enhances the system's capability to handle a larger number of open files and memory-locked segments
  #systemd.user.extraConfig = "DefaultLimitNOFILE=32768";
	
#  security.pam.loginLimits = [
#  	{ domain = "*"; item = "nofile"; type = "-"; value = "32768"; }
#  	{ domain = "*"; item = "memlock"; type = "-"; value = "32768"; }
#  ];

  security.pam.loginLimits = [
  {
  	domain = "*";
  	type = "hard";
  	item = "memlock";
  	value = "unlimited";
  }
  {
    domain = "*";
    type = "soft";
    item = "memlock";
    value = "unlimited";
  }
  ];

  environment.variables = 
  {
  	NIXOS_OZONE_WL = 1;
	AMD_USERQ = 1;
  };




  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = 
  	let
  		unstable = with pkgs; [
    		android-tools
   			arduino-ide
   			adbfs-rootless
    		adbtuifm
    		lyto
    		gnirehtet
		   gnirehtet
		   btop
		   bluetui
		   blueman
		   chntpw
		   chromium
		   distrobox
		   discordo
		   docker
		   element-web
		   element-call
		   element-desktop
			fastfetch
		   wget
		   hyfetch
			manix
		   micro
		   moonlight-qt
		   ncurses
		   nmap
		   noctalia-shell
		   nix-search-cli
		   nushell
		   fuzzel
		   freetype
		   file
		   ffmpeg
		   gphoto2
		   gnumake
			git
			gcc
			gnuradio
			gnuradioPackages.lora_sdr
		   imagemagick
		   inetutils
		   #javaPackages.compiler.openjdk8
		   jq
		   jetbrains.pycharm
		   jmtpfs
		   kitty
		   krita
		   #kdePackages.full
		   kdePackages.kleopatra
		   kdePackages.knewstuff
		   kdePackages.sddm-kcm
		   kdePackages.skanlite
		   kdePackages.skanpage
		   kdePackages.qtstyleplugin-kvantum
		   kdePackages.kcalc
		   kdePackages.ksvg
		   kdePackages.krfb
		   kdePackages.krdc
		   kdePackages.kfind
		   kdePackages.kdenlive
		   libsForQt5.qt5.qtquickcontrols
		   libsForQt5.qt5.qtquickcontrols2
		   kdePackages.filelight
		   logseq
		   libreoffice
		   obs-studio
		   openhantek6022
		   openiscsi
		   openssl
		   p7zip
		   pay-respects
		   python3
		   python313Packages.pip
			python312Packages.intelhex
			python313Packages.intelhex
			#python313Packages.proton-vpn-network-manager
		   podman
		   picocom
		   pwvucontrol
		   playerctl
		   prismlauncher
		   proton-pass
		   proton-vpn
		   prusa-slicer
		   # qemu
		   # qemu_kvm
		   # qemu_full
		   qemu-utils
		   OVMF
		   overlayed
		   spice-gtk
		   # libvirt
			rpi-imager
			rar
			rtl-sdr
		   screen
		   shellcheck
		   sixpair
		   simple-scan
		   sdrpp
		   tmux
		   tree
		   themechanger
		   ##thefuck (removed bc outdated)
		   uftpd
		   usbutils
		   unpaper
		   vesktop
		   # virt-manager
		   vscode.fhs
		   virtiofsd
		   wev
		   wireguard-tools
		  # wine that supports both 32-bit and 64-bit applications
		   wineWow64Packages.staging
		  # wine  32-bit
		   #wine
		  # native wayland support for wine (unstable)
		   #wineWowPackages.waylandFull
		   winetricks
		   wlvncc
		   corefonts
		   vista-fonts
		   xwayland-satellite
		   zenity
  		];
  		stable = with pkgs-stable; [
  			
  		];
  		other = [
  			pkgs-rpcs3.rpcs3
  		];
  	in unstable ++ stable ++ other;

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;

  systemd = {
    user.services.polkit-gnome-authentication-agent-1 = {
      description = "polkit-gnome-authentication-agent-1";
      wantedBy = [ "graphical-session.target" ];
      wants = [ "graphical-session.target" ];
      after = [ "graphical-session.target" ];
      serviceConfig = {
          Type = "simple";
          ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
          Restart = "on-failure";
          RestartSec = 1;
          TimeoutStopSec = 10;
        };
    };
  };


  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?

}```
