From: "yuri-becker" <yuri-becker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: Package for Darwin
Date: Tue, 13 Jan 2026 10:25:53 +0000
Message-ID: <476601.rc2685778324@nixpkgs.nixlore.dev>
In-Reply-To: <476601.rc2664954336@nixpkgs.nixlore.dev>
References: <476601@nixpkgs.nixlore.dev> <476601.rc2664954336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476601#discussion_r2685778324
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

@Aleksanaa Hope it's okay that im pinging you. Do you have any further thoughts on my comment, and would you still prefer me to put the version in the package.nix file?
