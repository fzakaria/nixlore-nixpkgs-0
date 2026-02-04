From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mockgen: modernize
Date: Wed, 04 Feb 2026 00:19:57 +0000
Message-ID: <486075.rc2761599542@nixpkgs.nixlore.dev>
In-Reply-To: <486075.rc2755816969@nixpkgs.nixlore.dev>
References: <486075@nixpkgs.nixlore.dev> <486075.rc2755816969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486075#discussion_r2761599542
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mockgen/package.nix b/pkgs/by-name/mo/mockgen/package.nix
> @@ -24,27 +23,27 @@ buildGoModule rec {
> [...]
> -    "-X=main.version=${version}"
> +    "-X=main.version=${finalAttrs.version}"
>      "-X=main.date=1970-01-01T00:00:00Z"
> -    "-X=main.commit=unknown"
> +    "-X=main.commit=${finalAttrs.src.rev}"
>    ];
>  
>    passthru.tests.version = testers.testVersion {

I had not, but that's a good call! I have updated the PR with that change.
