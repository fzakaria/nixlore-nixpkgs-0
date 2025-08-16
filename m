From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitFull: fix cross compilation evaluate and build
Date: Sat, 16 Aug 2025 16:13:24 +0000
Message-ID: <432788.rc2280491674@nixpkgs.nixlore.dev>
In-Reply-To: <432788.rc2280437712@nixpkgs.nixlore.dev>
References: <432788@nixpkgs.nixlore.dev> <432788.rc2280437712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432788#discussion_r2280491674
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1202,9 +1202,9 @@ with pkgs;
>  
>    # The full-featured Git.
>    gitFull = git.override {
> -    svnSupport = true;
> +    svnSupport = stdenv.buildPlatform == stdenv.hostPlatform;
>      guiSupport = true;
> -    sendEmailSupport = true;
> +    sendEmailSupport = stdenv.buildPlatform == stdenv.hostPlatform;

It shouldn't even need to be that. If it's a matter of disabling tests when building cross, we should do that -- the resulting package shouldn't need to execute anything in order to provide email sending support on the target platform.
