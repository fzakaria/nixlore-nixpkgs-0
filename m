From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qui: fix build
Date: Tue, 02 Jun 2026 12:36:26 +0000
Message-ID: <527099.rc3341191250@nixpkgs.nixlore.dev>
In-Reply-To: <527099.rc3340955267@nixpkgs.nixlore.dev>
References: <527099@nixpkgs.nixlore.dev> <527099.rc3340955267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527099#discussion_r3341191250
X-GitHub-Login: isabelroses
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

no unfortunately, that sets `HOME` we need to set `TMPDIR`
