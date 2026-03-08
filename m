From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solaar: init
Date: Sun, 08 Mar 2026 14:50:56 +0000
Message-ID: <497516.rc2901933391@nixpkgs.nixlore.dev>
In-Reply-To: <497516.patch.41e401ae9fd8@nixpkgs.nixlore.dev>
References: <497516@nixpkgs.nixlore.dev> <497516.patch.41e401ae9fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497516#discussion_r2901933391
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/solaar.nix b/nixos/modules/programs/solaar.nix
> @@ -0,0 +1,83 @@
> [...]
> +      extraArgs = mkOption {
> +        type = types.str;
> +        default = "";
> +        example = "--restart-on-wake-up";
> +        description = ''
> +          Extra arguments to pass to Solaar.
> +        '';
> +      };

```suggestion
      extraArgs = mkOption {
        type = types.listOf types.str;
        default = [ ];
        example = [ "--restart-on-wake-up" ];
        description = ''
          Extra arguments to pass to Solaar.
        '';
      };
```

I think this is a little nicer. Example using this method:

``` nix
programs.solaar = {
  enable = true;
  extraArgs = [
    "--restart-on-wake-up"
    "--hidraw /dev/hidraw2"
  ];
};
```
