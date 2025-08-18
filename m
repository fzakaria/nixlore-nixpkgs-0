From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kanata: using `configFile`; error: "Could not find the config file..."
Date: Mon, 18 Aug 2025 19:45:21 +0000
Message-ID: <434792.c3198190690@nixpkgs.nixlore.dev>
In-Reply-To: <434792@nixpkgs.nixlore.dev>
References: <434792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434792#issuecomment-3198190690
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following workaround in `configuration.nix` works:

```nix
{ config, pkgs, pkgs-unstable,  ... }:
let 
  # ....
  kanataConfig = pkgs.writeTextFile {
     name = "kanata-config";
     text = builtins.readFile ./qwerty.kbd;
  };
in
{
  # ...
  services.kanata = {
    enable = true;
    keyboards = {
      internalKeyboard = {
        devices = [
          # Replace the paths below with the appropriate device paths for your setup.
          # Use `ls /dev/input/by-path/` to find your keyboard devices.
          # ...
        ];
        extraDefCfg =  "process-unmapped-keys yes\n delegate-to-first-layer yes" ;
        configFile = kanataConfig;
      };
    };
  };
}
```

Is this the way how `configFile` is supposed to be used?
