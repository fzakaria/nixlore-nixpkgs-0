From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm-fixup-state-db: make it depend on nodejs-slim
Date: Wed, 10 Jun 2026 22:09:03 +0000
Message-ID: <528786.rc3391842077@nixpkgs.nixlore.dev>
In-Reply-To: <528786.patch.3c9cf6210c62@nixpkgs.nixlore.dev>
References: <528786@nixpkgs.nixlore.dev> <528786.patch.3c9cf6210c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528786#discussion_r3391842077
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/symlink.nix b/pkgs/development/web/nodejs/symlink.nix
> @@ -44,6 +44,10 @@
>                  "man"
>                  "out"
>                  "static"
> +
> +                # Filter out outputs that didn't exist on 25.11
> +                "npm"
> +                "corepack"

Note: I don't think this should be backported to 26.05, breaking `nodejs.passthru.npm` on stable is not the best.
Also, I'm not sure how the behaviour on 25.11 is related here?
