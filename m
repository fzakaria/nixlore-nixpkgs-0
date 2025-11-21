From: "razahussain81238" <razahussain81238@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jj-fzf: 0.33.0 -> 0.34.0, fix missing runtime dependencies
Date: Fri, 21 Nov 2025 05:54:40 +0000
Message-ID: <456681.rc2548618874@nixpkgs.nixlore.dev>
In-Reply-To: <456681.rc2474340227@nixpkgs.nixlore.dev>
References: <456681@nixpkgs.nixlore.dev> <456681.rc2474340227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456681#discussion_r2548618874
X-GitHub-Login: razahussain81238
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
> @@ -8,30 +8,95 @@
> [...]
> +        fzf
> +        gawk
> +        gnused
> +        jujutsu
> +        python3
> +        util-linux
> +      ]
> +    }:$PATH

Fixed\! Removed python3 and util-linux from nativeBuildInputs - they're only needed at runtime, not during build. They remain in buildInputs for proper cross-compilation support.
