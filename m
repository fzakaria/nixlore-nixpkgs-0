From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitFull: fix cross compilation evaluate and build
Date: Thu, 14 Aug 2025 22:59:23 +0000
Message-ID: <432788.rc2277891188@nixpkgs.nixlore.dev>
In-Reply-To: <432788.rc2277850954@nixpkgs.nixlore.dev>
References: <432788@nixpkgs.nixlore.dev> <432788.rc2277850954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432788#discussion_r2277891188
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

The thing is, we can absolutely make a working Perl with cross-compilation… I think‽ It's likely just an insufficiently substituted set of paths, I would think.
