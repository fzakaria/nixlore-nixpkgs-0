From: "LeateWonceslace" <LeateWonceslace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam missing Library: Persists through NixOS re-installation.
Date: Thu, 30 Apr 2026 13:44:57 +0000
Message-ID: <514891.c4352973688@nixpkgs.nixlore.dev>
In-Reply-To: <514891@nixpkgs.nixlore.dev>
References: <514891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514891#issuecomment-4352973688
X-GitHub-Login: LeateWonceslace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> some version control system

I use a script to make archives of my /etc/nixos/ folder which I then sometimes make off-system backups of.

Here is the output from `nix run nixpkgs#nix-info -- -m`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.24, NixOS, 26.05 (Yarara), 26.05.20260427.1c3fe55`
 - sandbox: `yes`
6`
 - nixpkgs: `/nix/store/l61vfkyy0qrnz9bmgx84fa7z3bjzhyp4-source`
```

As for how I installed Steam, this is the module I use to install games (Games.nix):
```
{config, pkgs, ...}:



{
	
	programs.steam = { #This is everything you need for Steam to work.
		enable = true; #Guess what this part does.
		remotePlay.openFirewall = true; # Open ports in the Firewall for Steam Remote Play
		dedicatedServer.openFirewall = true; # Open ports in the Firewall for Source Dedicated Server
	};

	programs.appimage = {#Allows Appimages to be run.
		enable = true;
		binfmt = true;
	};

	/*programs.nix-ld = { #Allows binaries intended for generic linux environments to run.
		enable = true;
		libraries = with pkgs; [
			#Add any missing dynamic libraries for unupackaged programs here.
		];
	};*/

	environment.systemPackages = with pkgs; [

		discord #talk with friends
		
		#Games
			openmw #Morrowind
			vintagestory #Minecraft-like
		
		#Emulation
			
			#Dedicated Emulators
			xemu#xbox emulator
			ryubing #switch Emulator

			#Retroarch
			#retroarch-full #Emulation Platform. Some Cores Compiled. Took maybe 5 minutes.
			(retroarch.withCores (cores: with cores; [
				# Cores
			]))

		#misc
		SDL2 #Supposed to make Steam input work properly.
		linuxKernel.packages.linux_zen.xpadneo #Xbox input driver
	];
	
}

```

It's been working this entire year, so I'm not sure how 

> that's usually the least-informed crowd

Yeah, the advice to repeatedly perform the same operations until it worked smacked of someone not knowing what they did that finally got a good result. I'll be sure to go to discourse.nixos.org when I next try to tackle the other issues I've been having.

This is the flake I was using before I re-installed NixOS:
```
#{config, pkgs, ...}:#Don't uncomment or it will break

{

	description = "Pinnacle";

	inputs = {
		nixpkgs.url = 		"nixpkgs/nixos-25.11";
		stblnixpkgs.url = 	"nixpkgs/nixos-25.11";
		unstnixpkgs.url = 	"nixpkgs/nixos-unstable";
	};

	outputs = {self, nixpkgs, stblnixpkgs, unstnixpkgs, ...}: #@ inputs:#
		{
		nixosConfigurations = {
			pinnacle = nixpkgs.lib.nixosSystem {
				system = "x84_64-linux"; 
				modules = [ 
					./configuration.nix
					./knus/Modules/Terminal.nix
					./knus/Modules/DE/Cinnamon/Cinnamon.nix #Why would I ever need anything else?
					#./knus/Modules/DE/xfce/xfce.nix
					#./knus/Modules/DE/WM/Niri.nix
					./knus/Modules/Users/Users.nix
					./knus/Modules/BasicGUI.nix
					./knus/Modules/Games.nix
					./knus/Modules/Virtualization.nix
					./knus/Modules/Unstable.nix
				]; 
			};
			stable = stblnixpkgs.lib.nixosSystem {
				system = "x84_64-linux";
				modules = [ 
					./configuration.nix 
					./knus/Modules/Terminal.nix
					./knus/Modules/DE/DE.nix
					./knus/Modules/Users/Users.nix
					./knus/Modules/BasicGUI.nix
					#./knus/Modules/Games.nix
					./knus/Modules/Virtualization.nix
				]; 
			};
			unstable = unstnixpkgs.lib.nixosSystem {
				system = "x84_64-linux"; 
				modules = [
					./configuration.nix 
					./knus/Modules/Terminal.nix
					./knus/Modules/DE/DE.nix
					./knus/Modules/Users/Users.nix
					./knus/Modules/BasicGUI.nix
					./knus/Modules/Games.nix
					./knus/Modules/Virtualization.nix
					./knus/Modules/Unstable.nix
				];
			};
		};
	};
}
```

Here is the flake I am **currently** using, which I modified from a flake I prepared in case I needed to spin up my system quickly. 
```
{

	description = "Initiate";

	inputs = {
		nixpkgs.url = "nixpkgs/nixos-unstable";#nixpkgs.url = "nixpkgs/nixos-25.11";
	};

	outputs = {self, nixpkgs, ...}:
		let
			lib = nixpkgs.lib;
		in {
		nixosConfigurations = {
			nixos = lib.nixosSystem {
				system = "x84_64-linux"; 
				modules = [ 
					({config, pkgs, ...}:{nix.settings.experimental-features = [ "nix-command" "flakes" ];}) #This should allow the flake to start without editing the main Config.
			
					./configuration.nix 
					./knus/Modules/Terminal.nix #Everything I need to comfortably edit inside the terminal.
					./knus/Modules/BasicGUI.nix 
					./knus/Modules/Games.nix 
					./knus/Modules/Users/Users.nix 
				]; 
			};
		};
	};
}
```

BasicGUI.nix is just a list of system packages not related to games.
Terminal.nix is the same as well as some Aliases I use.
Users.nix imports just my User module which defines my acconut for my system and in turn imports a module that automatically mounts a couple of disks.

My current config has only been edited to remove my user information.

```
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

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

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = true;

  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
 

  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
  #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  #  wget
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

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
  system.stateVersion = "25.11"; # Did you read the comment?

}
```
