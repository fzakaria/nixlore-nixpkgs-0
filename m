From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 11:51:23 +0000
Message-ID: <543446.rc3614046255@nixpkgs.nixlore.dev>
In-Reply-To: <543446.patch.885c272a438a@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev> <543446.patch.885c272a438a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#discussion_r3614046255
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nushell.nix b/nixos/modules/programs/nushell.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +let
> +  cfg = config.programs.nushell;
> +
> +  # Registers plugins via `plugin add` on first interactive launch.
> +  vendorAutoload = pkgs.writeTextDir "share/nushell/vendor/autoload/99-nixos-plugins.nu" ''

Final comment from me: While `00` is too early, `99` is too late. A user might want to write autoloads *after* plugins are loaded (and perhaps even use them in their autoloads).

`50` really seems like the sweet spot to me.

I'd also still appreciate the addition of an `autoloads` option, rather than hard-coding only one specific autoload.

Not only do you already have to write basically all the code for including an autoloads file in the nushell prefix anyway, so this is just an extra option definition, you could simply use that code with a `lib.mkDefault` to specify this autoloads file instead of a `let` binding, which makes it accessible to users for customization.

`let` bindings in modules are really inflexible, I try to get people to avoid them whenever possible (though this one is alright, in fairness, it's unlikely that someone will need to access it, and even if they do, it can theoretically be dug out of `environment.systemPackages`).
