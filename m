From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qui: fix build
Date: Tue, 02 Jun 2026 11:54:32 +0000
Message-ID: <527099.rc3340955267@nixpkgs.nixlore.dev>
In-Reply-To: <527099.patch.0c9fb871cee1@nixpkgs.nixlore.dev>
References: <527099@nixpkgs.nixlore.dev> <527099.patch.0c9fb871cee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527099#discussion_r3340955267
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
> @@ -67,6 +67,14 @@ buildGo126Module (finalAttrs: {
>      "-X main.PolarOrgID="
>    ];
>  
> +  # some season-pack tests use non-existent source paths (e.g. /media/...) and
> +  # assert on a same-filesystem check that resolves them up to /. go's
> +  # t.TempDir honours $TMPDIR, which defaults to /build. so just point it to
> +  # something sane
> +  preCheck = ''

can this be replaced with writableTmpDirAsHomeHook ?
