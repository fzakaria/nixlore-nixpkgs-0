From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.14 -> 0.1.18
Date: Fri, 08 Aug 2025 16:53:09 +0000
Message-ID: <432020.rc2263553241@nixpkgs.nixlore.dev>
In-Reply-To: <432020.rc2263378233@nixpkgs.nixlore.dev>
References: <432020@nixpkgs.nixlore.dev> <432020.rc2263378233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432020#discussion_r2263553241
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -8,23 +8,33 @@
> [...]
>      inherit (finalAttrs) src;
> -    hash = "sha256-9T31QlffPP6+ryRVN/7t0iMo+2AgwPb6l6CkYh6839U=";
> +    hash = "sha256-A0nb3jV8GuUsnr2K694uLMwD+MLyAys18AgaYUJt/HY=";
>    };
>  
> +  prePatch = ''
> +    cp ${./package-lock.json} package-lock.json
> +  '';

This is not resolved yet. You must open a PR against upstream, post the updated package-lock.json there in a PR, then, remove the local `package-lock.json` from here and use `fetchpatch` to retrieve the patch you posted upstream.
