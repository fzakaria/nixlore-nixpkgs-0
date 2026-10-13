From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/vellum: fix missing attribute on empty settings
Date: Tue, 13 Oct 2026 06:23:51 +0000
Message-ID: <555427.c6139619836@nixpkgs.nixlore.dev>
In-Reply-To: <555427@nixpkgs.nixlore.dev>
References: <555427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555427#issuecomment-6139619836
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’d also appreciate a few more changes since I just released v1.0.0:
> 
>     * Make the restart trigger conditional on the generated config. The fixed `/etc` string doesn’t track content changes:
>       ```nix
>       restartTriggers = lib.optionals (cfg.settings != { }) [
>         config.environment.etc."xdg/vellum/config.toml".source
>       ];
>       ```
> 
>     * Set `Type = "exec"`
> 
>     * Update the configuration link to [default-config.toml](https://github.com/greyxp1/vellum/blob/master/default-config.toml)
> 
>     * Add `fontconfig` to `buildInputs` for the new text stack
> 
>     * Install the generated shell completions and default config
> 
>     * Use the Vulkan RPATH addition in `postFixup` instead of the `LD_LIBRARY_PATH` wrapper, and enable `strictDeps`
> 
> 
> The [upstream package](https://github.com/greyxp1/vellum/blob/v1.0.0/nix/package.nix) and [NixOS module](https://github.com/greyxp1/vellum/blob/v1.0.0/nix/nixos.nix) have these changes for reference. Thank you for your work on this!

I've done all of the above and updated to 1.0.0 :3c
