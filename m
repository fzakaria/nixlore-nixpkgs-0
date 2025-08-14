From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitFull: fix cross compilation evaluate and build
Date: Thu, 14 Aug 2025 22:56:50 +0000
Message-ID: <432788.rc2277886372@nixpkgs.nixlore.dev>
In-Reply-To: <432788.rc2277850954@nixpkgs.nixlore.dev>
References: <432788@nixpkgs.nixlore.dev> <432788.rc2277850954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432788#discussion_r2277886372
X-GitHub-Login: doronbehar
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

According to Google `git add -i` and `git add -p` are an example for pretty basic commands that require Perl. For those on a diet we have `gitMinimal`.
