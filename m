From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pot: cleanup, fix
Date: Mon, 06 Apr 2026 08:27:04 +0000
Message-ID: <507101.rc3038570705@nixpkgs.nixlore.dev>
In-Reply-To: <507101.rc3038561836@nixpkgs.nixlore.dev>
References: <507101@nixpkgs.nixlore.dev> <507101.rc3038561836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507101#discussion_r3038570705
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pot/default.nix b/pkgs/development/python-modules/pot/default.nix
> @@ -1,40 +1,63 @@
> [...]
> -    tag = version;
> +    tag = finalAttrs.version;
>      hash = "sha256-db4fKXqvg9DEmbI/RTQWcOdw+3ccPk74ME0VDsXZlsQ=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace setup.cfg \
> +      --replace " --durations=20" "" \

Good catch, done.
