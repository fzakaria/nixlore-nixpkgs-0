From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stats: refactor build to data-driven Nix functions
Date: Mon, 24 Aug 2026 13:14:33 +0000
Message-ID: <542371.rc3843774721@nixpkgs.nixlore.dev>
In-Reply-To: <542371.rc3839853373@nixpkgs.nixlore.dev>
References: <542371@nixpkgs.nixlore.dev> <542371.rc3839853373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542371#discussion_r3843774721
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -319,24 +328,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ${lib.concatMapStrings (name: ''
> +      if [ -f "Modules/${name}/config.plist" ]; then
> +        cp "Modules/${name}/config.plist" "$app/Contents/Frameworks/${name}.framework/Resources/config.plist"
>        fi
> -    done
> +    '') moduleNames}
> 
>      makeWrapper "$app/Contents/MacOS/Stats" "$out/bin/stats"

Addressed in add26bef597c. The input is now `makeBinaryWrapper` while the existing `makeWrapper` call is unchanged. `$out/bin/stats` is a Mach-O wrapper. the runtime closure contains only Stats, LevelDB, and Snappy (no Bash) and measures 11.2 MiB versus 14.0 MiB.
