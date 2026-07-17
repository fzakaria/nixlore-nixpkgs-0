From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woxi: init at 0.2.0
Date: Fri, 17 Jul 2026 04:59:18 +0000
Message-ID: <540375.rc3600469190@nixpkgs.nixlore.dev>
In-Reply-To: <540375.patch.d5ee1a99f466@nixpkgs.nixlore.dev>
References: <540375@nixpkgs.nixlore.dev> <540375.patch.d5ee1a99f466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540375#discussion_r3600469190
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woxi/package.nix b/pkgs/by-name/wo/woxi/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    curl
> +  ];
> +
> +  # NOTE: `SetDirectory[]` tests look up the $HOME directory.
> +  preCheck = ''
> +    export HOME=$TMPDIR/fake-home
> +    mkdir -p $HOME
> +  '';

use `writableTmpDirAsHomeHook` instead
