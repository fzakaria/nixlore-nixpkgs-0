From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] fetchFromGitProvider: init from fetchFromGitHub's implementation
Date: Mon, 15 Jun 2026 15:34:40 +0000
Message-ID: <531707.rc3414687011@nixpkgs.nixlore.dev>
In-Reply-To: <531707.patch.0195f58c44da@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev> <531707.patch.0195f58c44da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707#discussion_r3414687011
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
> @@ -1,81 +1,66 @@
> [...]
> -        throw "private token login is only supported for https"
> -      else
> -        {
> -          netrcPhase = ''
> +        netrcPhase = nullIfNot private (
> +          lib.throwIfNot (protocol == "https") "private token login is only supported for https" ''
>              if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
>                echo "Error: Private fetchFromGitLab requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2

Seems like I forgot to change this one in my last PR.

Would you mind changing this to use `functionName`?
