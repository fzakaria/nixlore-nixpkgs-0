From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] basedmypy: drop
Date: Tue, 06 Jan 2026 20:09:25 +0000
Message-ID: <477537.rc2666148239@nixpkgs.nixlore.dev>
In-Reply-To: <477537.patch.c96e8053cb76@nixpkgs.nixlore.dev>
References: <477537@nixpkgs.nixlore.dev> <477537.patch.c96e8053cb76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477537#discussion_r2666148239
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1788,7 +1788,10 @@ self: super: with self; {
>  
>    base64io = callPackage ../development/python-modules/base64io { };
>  
> -  basedmypy = callPackage ../development/python-modules/basedmypy { };
> +  basedmypy =
> +    lib.warnOnInstantiate
> +      "basedmypy has been deprecated by upstream. Instead, use 'basedpyright' or 'ty'" # added 2026-01-06
> +      (callPackage ../development/python-modules/basedmypy { });

I could not find any examples of deprecated (but not aliased) python packages in nixpkgs. Putting the warning in `python-aliases.nix` gets overridden by `python-packages.nix`
