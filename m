From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Fri, 25 Jul 2025 18:19:55 +0000
Message-ID: <427615.rc2231756695@nixpkgs.nixlore.dev>
In-Reply-To: <427615.rc2229987706@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.rc2229987706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2231756695
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dict/gcide/default.nix b/pkgs/servers/dict/gcide/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +  sed-scripts = {
> +    check = ./sed-scripts/${version}-check.sed;
> +    fixes = ./sed-scripts/${version}-fixes.sed;
> +    post_webfilter = ./sed-scripts/${version}-post_webfilter.sed;
> +  };
> +
> +  ## TODO: make this not ugly?
> +  libmaa = builtins.head (builtins.filter (x: x.pname == "libmaa") pkgs.dict.buildInputs);

Heh, yeah was unexpected to me too...  but as I'm a week, or two, into learning the ways of Nix there's much I'm learning to expect ;-)

Sure I'd be happy to bring `libmaa` into the `pkgs/by-name` space, and make necessary changes to affected dependents...  Though hesitated initially, and may still hesitate on doing it, in this patch-set because it may create more `git diff` noise for reviewing.
