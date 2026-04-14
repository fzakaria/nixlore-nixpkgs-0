From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Tue, 14 Apr 2026 23:10:17 +0000
Message-ID: <497465.rc3083035003@nixpkgs.nixlore.dev>
In-Reply-To: <497465.rc3082993159@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.rc3082993159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3083035003
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +          --os="*"
> +
> +        # Bun stores one directory per resolved version under .bun/. Canonicalize
> +        # those entries into a stable package-name view before vendoring them.
> +        bun --bun ${./canonicalize-node-modules.ts}
> +
> +        # Rebuild .bin symlinks against the canonicalized .bun layout so the
> +        # vendored node_modules tree keeps deterministic relative targets.

This change makes the hash reliable across platforms in a way it was not before. My original plan was to drop Darwin support, but @yzhou216 asked me to spend significant time trying to make it work, including attempting cross-compilation. Now the suggestion is to drop Darwin support after all.

The level of debate over very minor details on a pull request that has been in good shape for quite a while is exhausting. I am done spending more time on it. If @qweered wants to get it over the line or build their own version, they are welcome to do so.
