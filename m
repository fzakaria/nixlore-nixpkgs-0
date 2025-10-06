From: "I-like-stuff" <I-like-stuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/resolvconf: Start script empty
Date: Mon, 06 Oct 2025 21:14:13 +0000
Message-ID: <449232.c3374177836@nixpkgs.nixlore.dev>
In-Reply-To: <449232@nixpkgs.nixlore.dev>
References: <449232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449232#issuecomment-3374177836
X-GitHub-Login: I-like-stuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't [look](https://github.com/NixOS/nixpkgs/blob/c875cac618a18036f32869826757c09edbb9f23a/nixos/modules/config/resolvconf.nix#L189-L197) empty to me, so more info needed. Please provide a reproducer flake.

this is my flake
```
{
 description = "NixOS configuration";

inputs = {
   nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
   home-manager = {
   url = "github:nix-community/home-manager";
   inputs.nixpkgs.follows = "nixpkgs";
};
   swww.url = "github:LGFae/swww";
   spicetify-nix = { 
    url = "github:Gerg-L/spicetify-nix";
    inputs.nixpkgs.follows = "nixpkgs";
};
   aagl = {
    url= "github:ezKEa/aagl-gtk-on-nix";
    inputs.nixpkgs.follows = "nixpkgs";
};  
   mcmojave-hyprcursor.url = "github:libadoxon/mcmojave-hyprcursor";
   fjordlauncher.url = "github:hero-persson/FjordLauncherUnlocked";
}; 
outputs = inputs@{ self, nixpkgs, home-manager, aagl, ... }: 

 {
     nixosConfigurations = {
      nixos = nixpkgs.lib.nixosSystem rec {
        specialArgs = { inherit self system inputs; };
        system = "x86_64-linux";
        modules = [
	{
          imports = [ aagl.nixosModules.default ];
          nix.settings = aagl.nixConfig;
          programs.anime-game-launcher.enable = true;
 } 
	  ./configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users.ash18 =  import ./home.nix; 
            extraSpecialArgs = { inherit inputs; };
           };
          }
        ];
      };
    };
  };
}  
```
