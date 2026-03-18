From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmscon: 9.3.1 -> 9.3.2, nixos/kmscon: run agetty under kmscon
Date: Wed, 18 Mar 2026 08:12:14 +0000
Message-ID: <489469.rc2951628571@nixpkgs.nixlore.dev>
In-Reply-To: <489469.patch.be703cf473ba@nixpkgs.nixlore.dev>
References: <489469@nixpkgs.nixlore.dev> <489469.patch.be703cf473ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489469#discussion_r2951628571
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -80,44 +137,45 @@ in
> [...]
> +            "--"
> +            loginScript
> +          ]
> +
> +        ))
>        ];
> -
> -      restartIfChanged = false;

Wouldn't this cause ttys to restart whenever kmscon or any unit option gets changed?

That would kill graphical sessions running on that VT, for instance.
