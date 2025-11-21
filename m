From: "razahussain81238" <razahussain81238@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jj-fzf: 0.33.0 -> 0.34.0, fix missing runtime dependencies
Date: Fri, 21 Nov 2025 05:53:19 +0000
Message-ID: <456681.rc2548616785@nixpkgs.nixlore.dev>
In-Reply-To: <456681.rc2474339214@nixpkgs.nixlore.dev>
References: <456681@nixpkgs.nixlore.dev> <456681.rc2474339214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456681#discussion_r2548616785
X-GitHub-Login: razahussain81238
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
> @@ -8,30 +8,95 @@
> [...]
> +
> +    # Install required dependencies
> +    install -D preflight.sh $out/bin/preflight.sh
> +    install -D version.sh $out/bin/version.sh
> +
> +    # Install lib directory and its contents
> +    mkdir -p $out/bin/lib
> +    cp -r lib/* $out/bin/lib/

Fixed! Moved helper scripts and lib/ directory to `$out/libexec/jj-fzf/` and updated the main script to find them there in postFixup.
