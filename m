From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Fri, 19 Jun 2026 15:07:05 +0000
Message-ID: <531887.rc3443282370@nixpkgs.nixlore.dev>
In-Reply-To: <531887.rc3440868591@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.rc3440868591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3443282370
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_0_16/package.nix b/pkgs/by-name/st/stalwart_0_16/package.nix
> @@ -0,0 +1,300 @@
> [...]
> +    "azure"
> +    "nats"
> +  ]
> +  ++ lib.optionals withFoundationdb [ "foundationdb" ]
> +  ++ lib.optionals stalwartEnterprise [ "enterprise" ];
> +
> +  doCheck = true;
> +  # doCheck = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);

GH Action runners are a bit temperamental.

Usually when `rustc` is killed by deadly signal, this is due to OOM killer.

It builds fine locally. I’ll post nixpkgs-review when I get home.
