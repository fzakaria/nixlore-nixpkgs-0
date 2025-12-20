From: "Aracnoss" <Aracnoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proton-ge-bin: not being added to Steam when used with programs.steam.extraCompatPackages
Date: Sat, 20 Dec 2025 17:10:09 +0000
Message-ID: <472746.c3677966521@nixpkgs.nixlore.dev>
In-Reply-To: <472746@nixpkgs.nixlore.dev>
References: <472746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472746#issuecomment-3677966521
X-GitHub-Login: Aracnoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for responding!
This is all the active configuration relating to Steam within my configuration:
```
{
  pkgs,
  config,
  lib,
  ...
}:
{
  options.modules.apps.gaming.launchers = {
    steam.enable = lib.mkEnableOption "Enable Steam";
  };
  config = lib.mkIf config.modules.apps.gaming.launchers.steam.enable {
    environment = {
      systemPackages = with pkgs; [
        steam
      ];
    };

    hardware.steam-hardware.enable = true;

    programs = {
      steam = {
        enable = true;
        remotePlay.openFirewall = true;
        localNetworkGameTransfers.openFirewall = true;
        extraCompatPackages = with pkgs; [ proton-ge-bin ];
      };
    };
  };
}
```
and for home-manager:
```
{
  lib,
  nixConfig,
  ...
}:
{
  config.home.sessionVariables = (lib.mkIf nixConfig.modules.apps.gaming.launchers.steam.enable) {
    STEAM_EXTRA_COMPAT_TOOLS_PATHS = "\${HOME}/.steam/root/compatabilitytools.d";
  };
}
```
This is my list of compat options, with no GE-Proton available:
https://github.com/user-attachments/assets/5e3c0717-44bc-4985-96bc-48081dcae425
