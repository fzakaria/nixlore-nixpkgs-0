From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: rust: Make rustcTargetSpec the primary entrypoint
Date: Wed, 01 Oct 2025 08:18:50 +0000
Message-ID: <446668.rc2393807144@nixpkgs.nixlore.dev>
In-Reply-To: <446668.rc2393733819@nixpkgs.nixlore.dev>
References: <446668@nixpkgs.nixlore.dev> <446668.rc2393733819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446668#discussion_r2393807144
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -488,29 +496,30 @@ let
> [...]
> +                  # We cannot know which subversion does the user want, and
> +                  # currently use WASI 0.1 as default for compatibility. Custom
> +                  # users can set `rust.rustcTargetSpec` to override it.
> +                  "${cpu_}-wasip1"
> +                else
> +                  "${cpu_}-${vendor_}-${kernel.name}${optionalString (abi.name != "unknown") "-${abi.name}"}";
>              in
>              # TODO: deprecate args.rustc in favour of args.rust after 23.05 is EOL.

Maybe. I think later. :)
