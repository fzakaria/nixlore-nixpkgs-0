From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] aliases: clean up
Date: Mon, 27 Oct 2025 16:04:04 +0000
Message-ID: <456065.rc2466239808@nixpkgs.nixlore.dev>
In-Reply-To: <456065.rc2465419141@nixpkgs.nixlore.dev>
References: <456065@nixpkgs.nixlore.dev> <456065.rc2465419141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456065#discussion_r2466239808
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -237,10 +237,10 @@ mapAliases {
> [...]
> -  system = lib.warnOnInstantiate "'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'" stdenv.hostPlatform.system; # Converted to warning 2025-10-27
> -  buildPlatform = lib.warnOnInstantiate "'buildPlatform' has been renamed to/replaced by 'stdenv.buildPlatform'" stdenv.buildPlatform; # Converted to warning 2025-10-27
> -  hostPlatform = lib.warnOnInstantiate "'hostPlatform' has been renamed to/replaced by 'stdenv.hostPlatform'" stdenv.hostPlatform; # Converted to warning 2025-10-27
> -  targetPlatform = lib.warnOnInstantiate "'targetPlatform' has been renamed to/replaced by 'stdenv.targetPlatform'" stdenv.targetPlatform; # Converted to warning 2025-10-27
> +  system = stdenv.hostPlatform.system; # Added 2021-10-22
> +  buildPlatform = stdenv.buildPlatform; # Added 2023-01-09
> +  hostPlatform = stdenv.hostPlatform; # Added 2023-01-09
> +  targetPlatform = stdenv.targetPlatform; # Added 2023-01-09

They have `# TODO: Remove from Nixpkgs and eventually turn into throws.` directly above them. Since they’re in the aliases file, almost nothing in Nixpkgs actually uses them already – though `pkgs/test/top-level/default.nix` does. If it wasn’t already after the freeze, I would just fix that turn these into warnings or throws. So I don’t think a “preserve” comment would quite be right.

(OTOH, making these warn without causing `nix search` to emit a bunch of spam is sort of annoying, since they’re not derivations. `lib.warnOnInstantiate` should work for the platform attribute sets. For `system`, I think we’d have to do `system = { __toString = _: lib.warn …; };`, which is *technically* a breaking change – e.g. `builtins.isString system` becomes `false`. Ideally, in future, `nix search` would learn about structured aliases so it can do the right thing, but I suppose at that point we won’t have a bunch of arbitrary values to deal with in the package set anyway…)
