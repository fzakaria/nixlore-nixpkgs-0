From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kiwix-serve: init module
Date: Thu, 05 Mar 2026 01:44:50 +0000
Message-ID: <496047.c4001506466@nixpkgs.nixlore.dev>
In-Reply-To: <496047@nixpkgs.nixlore.dev>
References: <496047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496047#issuecomment-4001506466
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, we can still use the link farm (no linking at runtime). Nix doesn't appear to have any issues linking to files outside the store:

```
let
  cfg = config.services.kiwix;
  mkLibrary =
    library:
    pkgs.linkFarm "zims" (
      lib.mapAttrsToList (name: path: {
        name = "${name}.zim";
        inherit path;
      }) library
    );
in
{
  options.services.kiwix = {
    // ...
    library = lib.mkOption {
      type = lib.types.attrsOf lib.types.path;
      default = {
        nix = pkgs.fetchurl {
          url = "https://download.kiwix.org/zim/devdocs/devdocs_en_nix_2026-01.zim";
          hash = "sha256-QxB9qDKSzzEU8t4droI08BXdYn+HMVkgiJMO3SoGTqM=";
        };
      };
    };
  };

  config = lib.mkIf cfg.enable (
    lib.mkMerge [
      {
        systemd.services.kiwix = {
          description = "Kiwix Server";
          wantedBy = [ "multi-user.target" ];
          after = [ "network.target" ];
          script = ''
            ${cfg.package}/bin/kiwix-serve \
               -i ${lib.strings.escapeShellArg cfg.address} \
               -p ${toString cfg.port} \
               "${mkLibrary cfg.library}"/*
          '';
```
