From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Fri, 25 Jul 2025 23:07:28 +0000
Message-ID: <427615.rc2232160669@nixpkgs.nixlore.dev>
In-Reply-To: <427615.patch.5bcba685c2f5@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.patch.5bcba685c2f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2232160669
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dict/gcide/default.nix b/pkgs/servers/dict/gcide/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    ];
> +
> +  patchPhase = ''
> +    sed -Ei "/The Collaborative International Dictionary of English v.${_major_debver}/ {
> +      s/${_major_debver}/${version}/ ;
> +    }" scan.l;
> +
> +    rm config.guess config.h.in config.sub configure install-sh;

This `rm` line should not be necessary
