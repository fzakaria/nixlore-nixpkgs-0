From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "signal-desktop: deprecate commandLineArgs override"
Date: Sat, 18 Apr 2026 07:33:23 +0000
Message-ID: <510420.c4273136761@nixpkgs.nixlore.dev>
In-Reply-To: <510420@nixpkgs.nixlore.dev>
References: <510420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510420#issuecomment-4273136761
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Arguably a warning still can be a breaking change, that's the only reason I think this PR can be considered valid. Unless there's a valid reason like security to override the breakage, if (say) warnings are treated as errors then it is unnecessary breakage.

> Depends on your definition of breaking. I consider my configuration broken unless it evaluates without warnings.

I'm not aware of any guidelines regarding stability guarantees for configurations with `NIX_ABORT_ON_WARN`. Perhaps this should be discussed in a dedicated issue. I'm fine with reverting this on stable until some consensus is reached. Personally, I would be in favor of treating new warnings as backward compatible.

> The problem is that there isn't really a standard way to modify just one file in a derivation while keeping everything else intact (other files and derivation attributes). Some options are collected [here](https://nixos.wiki/wiki/Nix_Cookbook#Wrapping_packages) but they destroy things like `meta` and `passthru`.

If you are fine with rebuilding the package then the last option listed in cookbook should be acceptable, right? It results in double wrapping but this should be harmless and the solution is even more general since you can also change env variables like `LANGUAGE` and not just command line flags.

> If a robust enough solution emerges it could perhaps be added as a [trivial builder](https://nixos.org/manual/nixpkgs/unstable/#chap-trivial-builders), and then `commandLineArgs` could either be reimplemented using that or deprecated with a warning mentioning that. This is just one possibility.

> I can get behind a new builder, I dislike `makeWrapper`.

IMO this is the wrong tool for the job: overrides should be used for build time configuration while aliases, wrapper scripts, and config files (possibly with nixos modules) are the right options for runtime config.

I understand that electron is severely lacking in the config files department and I would be in favor of doing [something similar to Arch](https://gitlab.archlinux.org/archlinux/packaging/packages/electron39/-/blob/7e5266bf10e6e78325aa8fe128dad310b6e56443/electron-launcher.sh) but this needs https://github.com/NixOS/nixpkgs/pull/487711 or equivalent so that wrapping electron apps is standardized.
