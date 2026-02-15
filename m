From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: expose makeMuslParsedPlatform
Date: Sun, 15 Feb 2026 07:13:20 +0000
Message-ID: <490520.rc2808689978@nixpkgs.nixlore.dev>
In-Reply-To: <490520.patch.4cd3967a6840@nixpkgs.nixlore.dev>
References: <490520@nixpkgs.nixlore.dev> <490520.patch.4cd3967a6840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490520#discussion_r2808689978
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -974,6 +974,41 @@ rec {
> [...]
> +    # is a well-formed platform with no missing fields.
> +    (
> +      x:
> +      lib.trivial.pipe x [
> +        (x: removeAttrs x [ "_type" ])
> +        mkSystem
> +      ]
> +    )

Just to point this out: This normalization was commented out before with the comment:

> It will be uncommented in a separate PR, in case it breaks the build.

I believe this modification is correct in principle tho, and if anything in `pkgs{Musl,Static}` breaks it should be fixed downstream. I don't expect any issues tho.
