From: "3333juul" <3333juul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: Declared folders aren't added
Date: Thu, 24 Jul 2025 16:39:01 +0000
Message-ID: <427756.c3114133314@nixpkgs.nixlore.dev>
In-Reply-To: <427756@nixpkgs.nixlore.dev>
References: <427756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427756#issuecomment-3114133314
X-GitHub-Login: 3333juul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and my config:
```nix
{
  lib,
  config,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (config.garden.system) mainUser;
  inherit (config.networking) hostName;

  homeDir = config.users.users.${mainUser}.home;
  cfg = config.garden.services.syncthing;
in {
  config = mkIf cfg.enable {
    services.syncthing = {
      enable = true;
      dataDir = homeDir;
      openDefaultPorts = true;
      configDir = "${homeDir}/.config/syncthing";
      user = mainUser;
      group = "users";
      guiAddress = "0.0.0.0:8384";
      inherit (cfg) overrideDevices;
      inherit (cfg) overrideFolders;

      settings = {
        devices = {
          "desktop" = mkIf (hostName != "desktop") {
            id = "DQKQIC3-HGHTTVZ-5HTLAYD-XVI36WW-RD7W3NK-PWVZ2AR-LRV5AAV-2DJBQQR";
          };

          "s21" = {
            id = "AH33REO-A7DKTJ2-WOW2PMV-RBMYWOY-7APMQ7H-F6OHHVW-QNPUAUB-KJTQLAK";
          };

          "noteAir3" = {
            id = "VUMQXRR-NBDKLJA-5F2EM56-ZWTQASA-VN5MLHZ-XJUNAFX-ZR5TRDM-LSNOEQV";
          };
        };

        folders = {
          "s21/photoroom" = {
            path = "${homeDir}/syncthing/s21/photoroom";
            devices = ["s21"];
            id = "s21-photoroom";
            versioning = {
              type = "simple";
              params.keep = 10;
            };
          };
        };
      };
    };

    # don't create default ~/Sync folder
    systemd.services.syncthing.environment.STNODEFAULTFOLDER = "true";
  };
}
```
