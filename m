From: "yuri-becker" <yuri-becker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: Package for Darwin
Date: Wed, 07 Jan 2026 12:43:22 +0000
Message-ID: <476601.rc2668286656@nixpkgs.nixlore.dev>
In-Reply-To: <476601.rc2664954336@nixpkgs.nixlore.dev>
References: <476601@nixpkgs.nixlore.dev> <476601.rc2664954336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476601#discussion_r2668286656
X-GitHub-Login: yuri-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
> @@ -1,74 +1,18 @@
> [...]
> -      '';
> -    });
> -
> -    # needed for nix-update
> -    inherit src;
> -  };
> +callPackage (if isDarwin then ./darwin.nix else ./linux.nix) {
> +  inherit src version;

~~Nvmd, just noticed that i wasn't inherting version and that was the change you suggested :see_no_evil: 
Will do :)~~
