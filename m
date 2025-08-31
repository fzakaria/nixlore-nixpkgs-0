From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Sun, 31 Aug 2025 21:07:35 +0000
Message-ID: <438728.rc2312628306@nixpkgs.nixlore.dev>
In-Reply-To: <438728.rc2312153112@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev> <438728.rc2312153112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#discussion_r2312628306
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -1,60 +1,96 @@
> [...]
> +    # TODO: Add nushell completion once #428168 hits unstable
> +    postInstall = ''
> +      installManPage target/${stdenv.hostPlatform.rust.cargoShortTarget}/assets/tv.1
> +
> +      installShellCompletion --cmd tv \
> +        television/utils/shell/completion.bash \
> +        television/utils/shell/completion.fish \
> +        television/utils/shell/completion.zsh

It should detect them based upon the extensions 
https://github.com/NixOS/nixpkgs/blob/8178f46ac3a78d11685a06c997e8ed55994dc727/pkgs/by-name/in/installShellFiles/setup-hook.sh#L159-L165

I'll play around with it.
