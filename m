From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init phrog package and displayManager module
Date: Mon, 09 Nov 2026 18:24:35 +0000
Message-ID: <558022.rc4516358945@nixpkgs.nixlore.dev>
In-Reply-To: <558022.patch.b254741691c1@nixpkgs.nixlore.dev>
References: <558022@nixpkgs.nixlore.dev> <558022.patch.b254741691c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558022#discussion_r4516358945
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/phrog.nix b/nixos/modules/services/display-managers/phrog.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +    phocConfig = lib.mkOption {
> +      type = lib.types.submodule {
> +        freeformType = iniFormat.type;
> +      };
> +      default = {
> +        core.xwayland = false;
> +        "output:DSI-1".scale = 3;

The [default for phosh](https://github.com/NixOS/nixpkgs/blob/cd3c5c1f9893273961b1e1306cab0f8cc230999b/nixos/modules/services/desktop-managers/phosh.nix#L39) is 2, so let's use the same here.

A value of 3 causes the UI to be cut off on the PinePhone Pro.

I noticed that we now have both `services.desktopManager.phosh.phocConfig` and `services.displayManager.phrog.phocConfig`. Those should probably eventually be deduplicated but maybe not in this PR.
