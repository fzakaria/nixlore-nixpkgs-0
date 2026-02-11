From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdktf-cli: fix: use nodejs_20
Date: Wed, 11 Feb 2026 08:05:02 +0000
Message-ID: <489273.rc2791917227@nixpkgs.nixlore.dev>
In-Reply-To: <489273.patch.a8175d63c3fa@nixpkgs.nixlore.dev>
References: <489273@nixpkgs.nixlore.dev> <489273.patch.a8175d63c3fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489273#discussion_r2791917227
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdktf-cli/package.nix b/pkgs/by-name/cd/cdktf-cli/package.nix
> @@ -63,10 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      go
>      makeWrapper
> -    nodejs
> +    nodejs_20
>      patchelf
>      removeReferencesTo
> -    yarn
> +    (yarn.override { nodejs = nodejs_20; })

Are you sure the yarn override is needed? I could be wrong, but I don't think it makes any difference to the application created in the end, and it means building an extra version of yarn.

It's been working fine for me without that part for a while, anyway.
