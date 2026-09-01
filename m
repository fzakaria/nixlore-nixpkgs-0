From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init phrog package and displayManager module
Date: Tue, 01 Sep 2026 02:06:57 +0000
Message-ID: <558022.rc3900132214@nixpkgs.nixlore.dev>
In-Reply-To: <558022.patch.b254741691c1@nixpkgs.nixlore.dev>
References: <558022@nixpkgs.nixlore.dev> <558022.patch.b254741691c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558022#discussion_r3900132214
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/phrog.nix b/nixos/modules/services/display-managers/phrog.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +        [output:DSI-1]
> +        scale = 3
> +      '';
> +      description = ''
> +        Contents of the `phoc.ini` the greeter's compositor is started with.
> +        The default sets suitable scale for a phone and assumes output is DSI-1
> +      '';

Assuming there's a let binding further up: `iniFormat =  pkgs.formats.ini { };`
```suggestion
      type = lib.types.submodule {
        freeformType = iniFormat.type;
      };
      default = {
        core.xwayland = false;
        "output:DSI-1".scale = 3;
      };
      description = ''
        Config rendered to the `phoc.ini` the greeter's compositor is started with.
        The default sets suitable scale for a phone and assumes output is DSI-1
        
        See <https://github.com/PhoshMobi/phoc/blob/main/src/phoc.ini.example> for more information.
      '';
```
