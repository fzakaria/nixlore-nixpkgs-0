From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] far2l: fix update script
Date: Tue, 20 Oct 2026 09:51:42 +0000
Message-ID: <576117.rc4323671987@nixpkgs.nixlore.dev>
In-Reply-To: <576117.rc4320162474@nixpkgs.nixlore.dev>
References: <576117@nixpkgs.nixlore.dev> <576117.rc4320162474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576117#discussion_r4323671987
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -134,7 +134,12 @@ stdenv.mkDerivation (finalAttrs: {
>      done
>    '';
>  
> -  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=master" ]; };
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version=branch=master"
> +      "--version-regex='v_(.*)'"

In your shell the single quotes are needed because bash would otherwise treat ( as syntax. But bash also removes those quotes, so nix-update only ever sees --version-regex=v_(.*).

extraArgs doesn’t go through that kind of shell parsing. Each list item is passed to nix-update as one complete argument. [maintainers/scripts/update.py ](https://github.com/NixOS/nixpkgs/blob/0976c8e4e6d489f375b25884dc7fd01dafdd94f5/maintainers/scripts/update.py#L241-L254)(which the update bot uses via update.nix) runs the script with shlex.quote on every item, so the shell keeps each one exactly as written. That means the quotes in "--version-regex='v_(.*)'" reach nix-update as part of the regex, and the update fails with No version matched the regex.

Give it a try [the same way the bot runs it](https://github.com/NixOS/nixpkgs-update/blob/e19b771893ebfc1c8a11e3b38870b21d4b88756f/src/Nix.hs#L266-L277):
`nix-shell maintainers/scripts/update.nix --argstr package far2l`

With the quoted form it fails. With my version it updates to `2.9.1-unstable-2026-10-10`
