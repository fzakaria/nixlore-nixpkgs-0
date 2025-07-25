From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Fri, 25 Jul 2025 17:01:52 +0000
Message-ID: <427615.rc2231622802@nixpkgs.nixlore.dev>
In-Reply-To: <427615.rc2229987706@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.rc2229987706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2231622802
X-GitHub-Login: dramforever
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

> TLDR: this'll have to be a change just before swashing commits and, for reasons, libmaa = pkgs.callPackage ../libmaa.nix { }; in the meantime will be used as a less obnoxious way of obtaining dependency x-)

Huh, I didn't expect that.

If it's not too much of an ask, consider bringing out `libmaa` into `pkgs/by-name`, and possibly also updating it to the latest version?
